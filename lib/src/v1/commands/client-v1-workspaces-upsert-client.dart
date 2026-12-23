// Copyright (c) Amesio <support@amesio.com>

/// Find a client by email, phone or external reference, and fill it or create it.

import '../command.dart';

/// Find a client by email, phone or external reference, and fill it or create it.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.upsertWorkspaceClient
class ClientV1WorkspacesUpsertClientCommand extends Command {
  /// Create a new [ClientV1WorkspacesUpsertClientCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  /// [body] is the request body.
  ClientV1WorkspacesUpsertClientCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
    dynamic body,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/clients/upsert',
          method: 'post',
          headers: headers,
          params: params,
          query: query,
          body: body,
        );
}
