// Copyright (c) Amesio <support@amesio.com>

/// List the delivery history of a webhook subscription (paginated).

import '../command.dart';

/// List the delivery history of a webhook subscription (paginated).
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.listWebhookDeliveries
class ClientV1WebhooksReadDeliveriesCommand extends Command {
  /// Create a new [ClientV1WebhooksReadDeliveriesCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WebhooksReadDeliveriesCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/integrations/webhooks/{webhookId}/deliveries',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
