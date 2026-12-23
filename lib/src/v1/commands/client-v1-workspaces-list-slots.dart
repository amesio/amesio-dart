// Copyright (c) Amesio <support@amesio.com>

/// List the times a service can be booked.

import '../command.dart';

/// List the times a service can be booked.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceSlots
class ClientV1WorkspacesListSlotsCommand extends Command {
  /// Create a new [ClientV1WorkspacesListSlotsCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WorkspacesListSlotsCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/slots',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
