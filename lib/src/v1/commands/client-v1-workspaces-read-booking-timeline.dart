// Copyright (c) Amesio <support@amesio.com>

/// Read the history of a booking.

import '../command.dart';

/// Read the history of a booking.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readBookingTimeline
class ClientV1WorkspacesReadBookingTimelineCommand extends Command {
  /// Create a new [ClientV1WorkspacesReadBookingTimelineCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WorkspacesReadBookingTimelineCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/bookings/{bookingId}/timeline',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
