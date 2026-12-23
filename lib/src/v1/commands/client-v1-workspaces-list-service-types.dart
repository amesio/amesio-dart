// Copyright (c) Amesio <support@amesio.com>

/// List workspace service types.

import '../command.dart';

/// List workspace service types.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listServiceTypes
class ClientV1WorkspacesListServiceTypesCommand extends Command {
  /// Create a new [ClientV1WorkspacesListServiceTypesCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WorkspacesListServiceTypesCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/service-types',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
