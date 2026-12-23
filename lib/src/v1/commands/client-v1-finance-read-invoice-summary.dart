// Copyright (c) Amesio <support@amesio.com>

/// Get one workspace invoice without the payer.

import '../command.dart';

/// Get one workspace invoice without the payer.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.finance.getWorkspaceInvoiceSummary
class ClientV1FinanceReadInvoiceSummaryCommand extends Command {
  /// Create a new [ClientV1FinanceReadInvoiceSummaryCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1FinanceReadInvoiceSummaryCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/invoice-summaries/{invoiceId}',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
