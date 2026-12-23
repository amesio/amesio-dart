// Copyright (c) Amesio <support@amesio.com>

/// HTTP client for communicating with the Amesio API.

import 'dart:math';

import 'package:http/http.dart' as http;

import 'command.dart';
import 'errors.dart';
import 'runtime_web.dart' if (dart.library.io) 'runtime_io.dart';

/// HTTP client for communicating with the Amesio API.
class Client {
  /// SDK version.
  static const String version = '1.0.8';

  /// The SDK's own product, `amesio-dart/<version>`: the part of the agent
  /// string every client shares.
  static const String _sdkUserAgent = 'amesio-dart/$version';

  /// One `name/version` product of RFC 9110 token characters.
  static final RegExp _userAgentProduct = RegExp(r"^[!#$%&'*+.^_`|~0-9A-Za-z-]+/[!#$%&'*+.^_`|~0-9A-Za-z-]+$");

  static const int _maxUserAgentProducts = 8;
  static const int _maxUserAgentProductLength = 64;

  /// Sent as `X-User-Agent`, built once per client:
  /// `[<product>/<version> ...] amesio-dart/<version>`.
  /// An entry that is not a valid product is dropped rather than failing the
  /// client, so a library that passes an undefined version never breaks its
  /// users' requests; at most the first 8 valid entries are kept, in the order
  /// given.
  static String _buildUserAgent(List<String> products) {
    final kept = products
        .where((entry) => entry.length <= _maxUserAgentProductLength && _userAgentProduct.hasMatch(entry))
        .take(_maxUserAgentProducts);

    return [...kept, _sdkUserAgent].join(' ');
  }

  /// Base URL for the API.
  final String endpoint;

  /// Default headers to include in every request.
  final Map<String, String> _defaultHeaders;

  /// Underlying HTTP client.
  final http.Client _client;

  /// Maximum number of retries for retryable errors.
  final int _maxRetries;

  /// Base delay in seconds for exponential backoff.
  final double _retryBaseDelay;

  /// Bound on each request, handed to every attempt.
  final Duration _timeout;

  /// Create a new [Client] with the given configuration options.
  ///
  /// [endpoint] is the base URL for the API.
  /// [apiKey] is a workspace API key, sent in the `X-API-Key` header.
  /// [accessToken] is an installed app's OAuth access token, sent as
  /// `Authorization: Bearer <token>`. Pass [apiKey] or [accessToken], not
  /// both: both throw an [ArgumentError]. An empty string counts as not given.
  /// [headers] are default headers to include in every request.
  /// [timeout] is the request timeout in seconds.
  /// [maxRetries] is the maximum number of retries for retryable errors.
  /// [retryBaseDelay] is the base delay in seconds for exponential backoff.
  /// [userAgentProducts] are `name/version` products that name what is built
  /// on the SDK, sent in front of it: `['my-crm-sync/2.1.0']` gives
  /// `my-crm-sync/2.1.0 amesio-dart/<version>`. An entry that is not a valid
  /// RFC 9110 token pair or is longer than 64 characters is ignored, and only
  /// the first 8 valid entries are kept. An `X-User-Agent` in [headers] still
  /// replaces the whole value.
  /// [telemetryDisabled] sends no `X-User-Agent` and ignores
  /// [userAgentProducts]; headers in [headers] still go out untouched. Outside
  /// a browser, setting the environment variable `AMESIO_TELEMETRY_DISABLED` to
  /// `1` or `true` (any case) has the same effect. The client never sets
  /// `User-Agent` either way: the platform sends its own, or the one given in
  /// [headers].
  Client({
    this.endpoint = 'https://api.amesio.com',
    String? apiKey,
    String? accessToken,
    Map<String, String>? headers,
    double timeout = 30.0,
    int maxRetries = 3,
    double retryBaseDelay = 0.5,
    List<String> userAgentProducts = const [],
    bool telemetryDisabled = false,
  })  : _defaultHeaders = _defaultHeadersFor(
          apiKey: apiKey,
          accessToken: accessToken,
          headers: headers,
          userAgent: telemetryDisabled || isTelemetryDisabledByEnvironment() ? null : _buildUserAgent(userAgentProducts),
        ),
        _maxRetries = maxRetries,
        _retryBaseDelay = retryBaseDelay,
        _timeout = Duration(milliseconds: (timeout * 1000).round()),
        _client = http.Client();

  /// The headers every request starts from. First in the initializer list, so
  /// both an [apiKey] and an [accessToken] throw before the client builds
  /// anything.
  static Map<String, String> _defaultHeadersFor({
    required String? apiKey,
    required String? accessToken,
    required Map<String, String>? headers,
    required String? userAgent,
  }) {
    final hasApiKey = apiKey != null && apiKey.isNotEmpty;
    final hasAccessToken = accessToken != null && accessToken.isNotEmpty;

    if (hasApiKey && hasAccessToken) {
      throw ArgumentError('Pass either apiKey or accessToken to the Amesio client, not both.');
    }

    // The caller's headers follow X-User-Agent, so theirs wins however it is
    // spelled once package:http folds the map into its case-insensitive one.
    return {
      if (userAgent != null) 'X-User-Agent': userAgent,
      ...?headers,
      if (apiKey != null && apiKey.isNotEmpty) 'X-API-Key': apiKey,
      if (hasAccessToken) 'Authorization': 'Bearer $accessToken',
    };
  }

  static final Random _random = Random.secure();

  /// A random (version 4) UUID.
  static String _uuidV4() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;

    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}-'
        '${hex.substring(16, 20)}-${hex.substring(20)}';
  }

  /// The default headers for one logical call, on a copy, so the client and
  /// concurrent calls never see another call's credential. An [apiKey] or
  /// [accessToken] given to [send] replaces every credential header the client
  /// would send, however it was spelled in `headers`. A POST or PATCH gets one
  /// `Idempotency-Key`, minted before the retry loop, so every attempt carries
  /// the same key and a retried request the server already applied is not
  /// applied twice. A key the caller set on the command is kept.
  Map<String, String> _headersForCall(Command command, String? apiKey, String? accessToken) {
    final hasApiKey = apiKey != null && apiKey.isNotEmpty;
    final hasAccessToken = accessToken != null && accessToken.isNotEmpty;

    if (hasApiKey && hasAccessToken) {
      throw ArgumentError('Pass either apiKey or accessToken to send, not both.');
    }

    final hasCredential = hasApiKey || hasAccessToken;
    final method = command.method.toUpperCase();
    final hasKey = command.headers.keys.any((key) => key.toLowerCase() == 'idempotency-key');
    final needsKey = (method == 'POST' || method == 'PATCH') && !hasKey;

    return {
      for (final entry in _defaultHeaders.entries)
        if (!hasCredential || !_isCredentialHeader(entry.key)) entry.key: entry.value,
      if (apiKey != null && apiKey.isNotEmpty) 'X-API-Key': apiKey,
      if (hasAccessToken) 'Authorization': 'Bearer $accessToken',
      if (needsKey) 'Idempotency-Key': _uuidV4(),
    };
  }

  static bool _isCredentialHeader(String name) {
    final lower = name.toLowerCase();

    return lower == 'x-api-key' || lower == 'authorization';
  }

  bool _isRetryable(int statusCode) {
    return statusCode == 429 || statusCode >= 500;
  }

  void _raiseForStatus(CommandResult result) {
    final status = int.parse(result.statusCode);

    if (status >= 200 && status < 300) return;

    var message = '';
    if (result.body is Map<String, dynamic>) {
      message = (result.body as Map<String, dynamic>)['message'] ?? '';
    }

    switch (status) {
      case 400:
        throw ValidationException(message: message, statusCode: status, body: result.body);
      case 401:
        throw UnauthorizedException(message: message, statusCode: status, body: result.body);
      case 403:
        throw ForbiddenException(message: message, statusCode: status, body: result.body);
      case 404:
        throw NotFoundException(message: message, statusCode: status, body: result.body);
      case 409:
        throw ConflictException(message: message, statusCode: status, body: result.body);
      case 429:
        throw RateLimitException(message: message, statusCode: status, body: result.body);
      default:
        if (status >= 500) {
          throw ServerException(message: message, statusCode: status, body: result.body);
        }
        throw AmesioException(message: message, statusCode: status, body: result.body);
    }
  }

  /// Send a command to the API with automatic retries.
  ///
  /// [command] is the command instance to execute against the API.
  /// [raiseOnError] if true, throws typed exceptions on non-2xx responses.
  /// [apiKey] is a workspace API key for this request only, sent in the
  /// `X-API-Key` header.
  /// [accessToken] is an OAuth access token for this request only, sent as
  /// `Authorization: Bearer <token>`.
  ///
  /// A credential given here authenticates this request, and every retry of
  /// it, instead of the client's: the client's `X-API-Key` and `Authorization`
  /// headers, from its credential or its `headers`, are left out. Headers set
  /// on the command still win. The client itself is unchanged. Giving both
  /// [apiKey] and [accessToken] throws an [ArgumentError] and sends nothing.
  Future<CommandResult> send(
    Command command, {
    bool raiseOnError = true,
    String? apiKey,
    String? accessToken,
  }) async {
    CommandResult? lastResult;
    final callHeaders = _headersForCall(command, apiKey, accessToken);

    for (var attempt = 0; attempt <= _maxRetries; attempt++) {
      final result = await command.send(_client, endpoint, callHeaders, timeout: _timeout);
      lastResult = result;

      if (result.success) return result;

      final status = int.parse(result.statusCode);

      if (!_isRetryable(status) || attempt == _maxRetries) break;

      final delay = Duration(
        milliseconds: (_retryBaseDelay * 1000 * (1 << attempt)).toInt(),
      );
      await Future.delayed(delay);
    }

    if (raiseOnError && lastResult != null && !lastResult.success) {
      _raiseForStatus(lastResult);
    }

    return lastResult!;
  }

  /// Close the underlying HTTP client.
  void close() {
    _client.close();
  }
}
