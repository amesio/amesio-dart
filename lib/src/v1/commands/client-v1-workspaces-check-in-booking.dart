// Copyright (c) Amesio <support@amesio.com>

/// Check a booking in at the front desk.

import '../command.dart';

/// Check a booking in at the front desk.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.checkInBooking
class ClientV1WorkspacesCheckInBookingCommand extends Command {
  /// Create a new [ClientV1WorkspacesCheckInBookingCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WorkspacesCheckInBookingCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/bookings/{bookingId}/check-in',
          method: 'post',
          headers: headers,
          params: params,
          query: query,
        );
}
