// Copyright (c) Amesio <support@amesio.com>

/// Archive a client.

import '../command.dart';

/// Archive a client.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.archiveClient
class ClientV1WorkspacesArchiveClientCommand extends Command {
  /// Create a new [ClientV1WorkspacesArchiveClientCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WorkspacesArchiveClientCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/clients/{clientId}',
          method: 'delete',
          headers: headers,
          params: params,
          query: query,
        );
}
