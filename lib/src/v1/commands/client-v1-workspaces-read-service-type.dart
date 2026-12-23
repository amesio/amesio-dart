// Copyright (c) Amesio <support@amesio.com>

/// Read one service.

import '../command.dart';

/// Read one service.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readServiceType
class ClientV1WorkspacesReadServiceTypeCommand extends Command {
  /// Create a new [ClientV1WorkspacesReadServiceTypeCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WorkspacesReadServiceTypeCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/service-types/{serviceTypeId}',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
