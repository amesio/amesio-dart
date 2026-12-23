// Copyright (c) Amesio <support@amesio.com>

/// Change a client.

import '../command.dart';

/// Change a client.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.updateClient
class ClientV1WorkspacesUpdateClientCommand extends Command {
  /// Create a new [ClientV1WorkspacesUpdateClientCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  /// [body] is the request body.
  ClientV1WorkspacesUpdateClientCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
    dynamic body,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/clients/{clientId}',
          method: 'patch',
          headers: headers,
          params: params,
          query: query,
          body: body,
        );
}
