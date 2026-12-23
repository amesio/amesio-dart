// Copyright (c) Amesio <support@amesio.com>

/// Read a single workspace.

import '../command.dart';

/// Read a single workspace.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.getWorkspace
class ClientV1WorkspacesReadOneCommand extends Command {
  /// Create a new [ClientV1WorkspacesReadOneCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WorkspacesReadOneCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
