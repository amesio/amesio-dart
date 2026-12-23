// Copyright (c) Amesio <support@amesio.com>

/// Mark a booking as no-show.

import '../command.dart';

/// Mark a booking as no-show.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.markNoShow
class ClientV1WorkspacesMarkNoShowCommand extends Command {
  /// Create a new [ClientV1WorkspacesMarkNoShowCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  /// [body] is the request body.
  ClientV1WorkspacesMarkNoShowCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
    dynamic body,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/bookings/{bookingId}/no-show',
          method: 'post',
          headers: headers,
          params: params,
          query: query,
          body: body,
        );
}
