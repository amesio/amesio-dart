// Copyright (c) Amesio <support@amesio.com>

/// Base command class for API requests.

import 'dart:convert';

import 'package:http/http.dart' as http;

/// Result of an API command execution.
class CommandResult {
  /// Whether the request was successful (2xx status code).
  final bool success;

  /// HTTP status code as a string.
  final String statusCode;

  /// Response headers.
  final Map<String, String> headers;

  /// Decoded response body.
  final dynamic body;

  /// Create a new [CommandResult].
  const CommandResult({
    required this.success,
    required this.statusCode,
    required this.headers,
    this.body,
  });
}

/// Encapsulates an API request with typed input and HTTP transport logic.
abstract class Command {
  /// URL path template.
  final String path;

  /// HTTP method.
  final String method;

  /// Request headers including authorization.
  final Map<String, String> headers;

  /// Path parameters.
  final Map<String, String>? params;

  /// Query string parameters.
  final Map<String, dynamic>? query;

  /// Request body.
  final dynamic body;

  static final RegExp _pathParamRe = RegExp(r'\{([a-zA-Z0-9]+)\}');

  /// Create a new [Command].
  const Command({
    required this.path,
    required this.method,
    this.headers = const {},
    this.params,
    this.query,
    this.body,
  });

  /// Replace path parameter placeholders with percent-encoded values, so a
  /// value carrying `/`, `?` or `#` stays one path segment.
  String _compilePath() {
    if (params == null) return path;

    return path.replaceAllMapped(_pathParamRe, (match) {
      final key = match.group(1)!;
      final value = params![key];

      return value != null ? Uri.encodeComponent(value) : match.group(0)!;
    });
  }

  /// Execute the command against the API client.
  ///
  /// [client] is the HTTP client to use for sending the request.
  /// [baseUrl] is the base URL for the API.
  /// [defaultHeaders] are default headers to merge with command headers.
  /// [timeout] bounds the whole request; null waits indefinitely.
  Future<CommandResult> send(
    http.Client client,
    String baseUrl,
    Map<String, String> defaultHeaders, {
    Duration? timeout,
  }) async {
    final compiledPath = _compilePath();
    var uri = Uri.parse('$baseUrl$compiledPath');

    if (query != null) {
      uri = uri.replace(queryParameters: query!.map(
        (key, value) => MapEntry(key, value.toString()),
      ));
    }

    final mergedHeaders = {...defaultHeaders, ...headers};

    late Future<http.Response> pending;

    switch (method.toLowerCase()) {
      case 'get':
        pending = client.get(uri, headers: mergedHeaders);
        break;
      case 'post':
        pending = client.post(
          uri,
          headers: {...mergedHeaders, 'Content-Type': 'application/json'},
          body: body != null ? jsonEncode(body) : null,
        );
        break;
      case 'put':
        pending = client.put(
          uri,
          headers: {...mergedHeaders, 'Content-Type': 'application/json'},
          body: body != null ? jsonEncode(body) : null,
        );
        break;
      case 'patch':
        pending = client.patch(
          uri,
          headers: {...mergedHeaders, 'Content-Type': 'application/json'},
          body: body != null ? jsonEncode(body) : null,
        );
        break;
      case 'delete':
        pending = client.delete(uri, headers: mergedHeaders);
        break;
      default:
        throw UnsupportedError('HTTP method $method is not supported');
    }

    final response = await (timeout != null ? pending.timeout(timeout) : pending);

    final success = response.statusCode >= 200 && response.statusCode < 300;
    dynamic responseBody;

    if (response.body.isNotEmpty) {
      try {
        responseBody = jsonDecode(response.body);
      } catch (_) {
        responseBody = response.body;
      }
    }

    return CommandResult(
      success: success,
      statusCode: response.statusCode.toString(),
      headers: response.headers,
      body: responseBody,
    );
  }
}
