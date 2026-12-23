// Copyright (c) Amesio <support@amesio.com>

/// Cancel an event the app added.

import '../command.dart';

/// Cancel an event the app added.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.apps.cancelAddedEvent
class ClientV1AppsCancelAddedEventCommand extends Command {
  /// Create a new [ClientV1AppsCancelAddedEventCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1AppsCancelAddedEventCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/apps/added-events/{externalRef}',
          method: 'delete',
          headers: headers,
          params: params,
          query: query,
        );
}
