// Copyright (c) Amesio <support@amesio.com>

/// List bookings for a workspace (paginated).

import '../command.dart';

/// List bookings for a workspace (paginated).
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceBookings
class ClientV1WorkspacesReadWorkspaceBookingsCommand extends Command {
  /// Create a new [ClientV1WorkspacesReadWorkspaceBookingsCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WorkspacesReadWorkspaceBookingsCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/bookings',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
