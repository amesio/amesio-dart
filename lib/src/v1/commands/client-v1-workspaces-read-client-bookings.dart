// Copyright (c) Amesio <support@amesio.com>

/// List a client's bookings.

import '../command.dart';

/// List a client's bookings.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceClientBookings
class ClientV1WorkspacesReadClientBookingsCommand extends Command {
  /// Create a new [ClientV1WorkspacesReadClientBookingsCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WorkspacesReadClientBookingsCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/clients/{clientId}/bookings',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
