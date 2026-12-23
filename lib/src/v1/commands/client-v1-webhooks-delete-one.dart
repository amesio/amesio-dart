// Copyright (c) Amesio <support@amesio.com>

/// Delete a webhook subscription.

import '../command.dart';

/// Delete a webhook subscription.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.deleteWebhookSubscription
class ClientV1WebhooksDeleteOneCommand extends Command {
  /// Create a new [ClientV1WebhooksDeleteOneCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WebhooksDeleteOneCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/integrations/webhooks/{webhookId}',
          method: 'delete',
          headers: headers,
          params: params,
          query: query,
        );
}
