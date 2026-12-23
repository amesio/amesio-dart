// Copyright (c) Amesio <support@amesio.com>

/// Send a past delivery to the subscription again.

import '../command.dart';

/// Send a past delivery to the subscription again.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.replayWebhookDelivery
class ClientV1WebhooksReplayDeliveryCommand extends Command {
  /// Create a new [ClientV1WebhooksReplayDeliveryCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WebhooksReplayDeliveryCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/integrations/webhooks/{webhookId}/deliveries/{deliveryId}/replay',
          method: 'post',
          headers: headers,
          params: params,
          query: query,
        );
}
