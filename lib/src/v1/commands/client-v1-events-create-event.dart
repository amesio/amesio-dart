// Copyright (c) Amesio <support@amesio.com>

/// Create a new calendar event.

import '../command.dart';

/// Create a new calendar event.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.events.createEvent
class ClientV1EventsCreateEventCommand extends Command {
  /// Create a new [ClientV1EventsCreateEventCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  /// [body] is the request body.
  ClientV1EventsCreateEventCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
    dynamic body,
  }) : super(
          path: '/v1/events',
          method: 'post',
          headers: headers,
          params: params,
          query: query,
          body: body,
        );
}
