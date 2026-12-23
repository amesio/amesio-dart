// Copyright (c) Amesio <support@amesio.com>

/// Rotate the signing secret of a webhook subscription.

import '../command.dart';

/// Rotate the signing secret of a webhook subscription.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.rotateWebhookSecret
class ClientV1WebhooksRotateSecretCommand extends Command {
  /// Create a new [ClientV1WebhooksRotateSecretCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  /// [body] is the request body.
  ClientV1WebhooksRotateSecretCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
    dynamic body,
  }) : super(
          path: '/v1/integrations/webhooks/{webhookId}/rotate-secret',
          method: 'post',
          headers: headers,
          params: params,
          query: query,
          body: body,
        );
}
