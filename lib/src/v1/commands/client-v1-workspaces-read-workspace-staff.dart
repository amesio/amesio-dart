// Copyright (c) Amesio <support@amesio.com>

/// List the members of a workspace.

import '../command.dart';

/// List the members of a workspace.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceStaff
class ClientV1WorkspacesReadWorkspaceStaffCommand extends Command {
  /// Create a new [ClientV1WorkspacesReadWorkspaceStaffCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WorkspacesReadWorkspaceStaffCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/staff',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
