// Copyright (c) Amesio <support@amesio.com>

/// Move a booking to a new range.

import '../command.dart';

/// Move a booking to a new range.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.rescheduleBooking
class ClientV1WorkspacesRescheduleBookingCommand extends Command {
  /// Create a new [ClientV1WorkspacesRescheduleBookingCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  /// [body] is the request body.
  ClientV1WorkspacesRescheduleBookingCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
    dynamic body,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/bookings/{bookingId}/reschedule',
          method: 'post',
          headers: headers,
          params: params,
          query: query,
          body: body,
        );
}
