// Copyright (c) Amesio <support@amesio.com>

/// Read a workspace client by ID.

import '../command.dart';

/// Read a workspace client by ID.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readWorkspaceClient
class ClientV1WorkspacesReadClientCommand extends Command {
  /// Create a new [ClientV1WorkspacesReadClientCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WorkspacesReadClientCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/clients/{clientId}',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
