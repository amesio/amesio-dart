// Copyright (c) Amesio <support@amesio.com>

/// Partial update of a webhook subscription.

import '../command.dart';

/// Partial update of a webhook subscription.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.updateWebhookSubscription
class ClientV1WebhooksUpdateOneCommand extends Command {
  /// Create a new [ClientV1WebhooksUpdateOneCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  /// [body] is the request body.
  ClientV1WebhooksUpdateOneCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
    dynamic body,
  }) : super(
          path: '/v1/integrations/webhooks/{webhookId}',
          method: 'patch',
          headers: headers,
          params: params,
          query: query,
          body: body,
        );
}
