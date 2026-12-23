// Copyright (c) Amesio <support@amesio.com>

/// Create a workspace client.

import '../command.dart';

/// Create a workspace client.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.createWorkspaceClient
class ClientV1WorkspacesCreateClientCommand extends Command {
  /// Create a new [ClientV1WorkspacesCreateClientCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  /// [body] is the request body.
  ClientV1WorkspacesCreateClientCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
    dynamic body,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/clients',
          method: 'post',
          headers: headers,
          params: params,
          query: query,
          body: body,
        );
}
