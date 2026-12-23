// Copyright (c) Amesio <support@amesio.com>

/// Cancel a booking of the workspace.

import '../command.dart';

/// Cancel a booking of the workspace.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.cancelWorkspaceBooking
class ClientV1WorkspacesCancelBookingCommand extends Command {
  /// Create a new [ClientV1WorkspacesCancelBookingCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WorkspacesCancelBookingCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/bookings/{bookingId}/cancel',
          method: 'post',
          headers: headers,
          params: params,
          query: query,
        );
}
