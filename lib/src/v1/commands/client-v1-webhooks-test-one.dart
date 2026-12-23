// Copyright (c) Amesio <support@amesio.com>

/// Send a test delivery to a webhook subscription.

import '../command.dart';

/// Send a test delivery to a webhook subscription.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.testWebhookSubscription
class ClientV1WebhooksTestOneCommand extends Command {
  /// Create a new [ClientV1WebhooksTestOneCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WebhooksTestOneCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/integrations/webhooks/{webhookId}/test',
          method: 'post',
          headers: headers,
          params: params,
          query: query,
        );
}
