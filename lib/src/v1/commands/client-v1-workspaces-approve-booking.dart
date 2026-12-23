// Copyright (c) Amesio <support@amesio.com>

/// Approve a workspace booking.

import '../command.dart';

/// Approve a workspace booking.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.approveBooking
class ClientV1WorkspacesApproveBookingCommand extends Command {
  /// Create a new [ClientV1WorkspacesApproveBookingCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  /// [body] is the request body.
  ClientV1WorkspacesApproveBookingCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
    dynamic body,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/bookings/{bookingId}/approve',
          method: 'post',
          headers: headers,
          params: params,
          query: query,
          body: body,
        );
}
