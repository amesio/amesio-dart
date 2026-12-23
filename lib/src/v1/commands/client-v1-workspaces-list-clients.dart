// Copyright (c) Amesio <support@amesio.com>

/// List workspace clients.

import '../command.dart';

/// List workspace clients.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceClients
class ClientV1WorkspacesListClientsCommand extends Command {
  /// Create a new [ClientV1WorkspacesListClientsCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WorkspacesListClientsCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/clients',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
