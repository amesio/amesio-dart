// Copyright (c) Amesio <support@amesio.com>

/// Create a webhook subscription.

import '../command.dart';

/// Create a webhook subscription.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.createWebhookSubscription
class ClientV1WebhooksCreateOneCommand extends Command {
  /// Create a new [ClientV1WebhooksCreateOneCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  /// [body] is the request body.
  ClientV1WebhooksCreateOneCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
    dynamic body,
  }) : super(
          path: '/v1/integrations/webhooks',
          method: 'post',
          headers: headers,
          params: params,
          query: query,
          body: body,
        );
}
