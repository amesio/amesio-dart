// Copyright (c) Amesio <support@amesio.com>

/// Read one booking of a workspace by ID.

import '../command.dart';

/// Read one booking of a workspace by ID.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readWorkspaceBooking
class ClientV1WorkspacesReadWorkspaceBookingCommand extends Command {
  /// Create a new [ClientV1WorkspacesReadWorkspaceBookingCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WorkspacesReadWorkspaceBookingCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/bookings/{bookingId}',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
