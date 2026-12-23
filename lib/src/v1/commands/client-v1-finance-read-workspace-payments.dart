// Copyright (c) Amesio <support@amesio.com>

/// List a workspace's payments (paginated).

import '../command.dart';

/// List a workspace's payments (paginated).
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.finance.listWorkspacePayments
class ClientV1FinanceReadWorkspacePaymentsCommand extends Command {
  /// Create a new [ClientV1FinanceReadWorkspacePaymentsCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1FinanceReadWorkspacePaymentsCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/payments',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
