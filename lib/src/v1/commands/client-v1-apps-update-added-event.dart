// Copyright (c) Amesio <support@amesio.com>

/// Change an event the app added.

import '../command.dart';

/// Change an event the app added.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.apps.updateAddedEvent
class ClientV1AppsUpdateAddedEventCommand extends Command {
  /// Create a new [ClientV1AppsUpdateAddedEventCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  /// [body] is the request body.
  ClientV1AppsUpdateAddedEventCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
    dynamic body,
  }) : super(
          path: '/v1/apps/added-events/{externalRef}',
          method: 'patch',
          headers: headers,
          params: params,
          query: query,
          body: body,
        );
}
