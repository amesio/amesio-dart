// Copyright (c) Amesio <support@amesio.com>

/// List a workspace's invoices without the payer (paginated).

import '../command.dart';

/// List a workspace's invoices without the payer (paginated).
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.finance.listWorkspaceInvoiceSummaries
class ClientV1FinanceReadInvoiceSummariesCommand extends Command {
  /// Create a new [ClientV1FinanceReadInvoiceSummariesCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1FinanceReadInvoiceSummariesCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/invoice-summaries',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
