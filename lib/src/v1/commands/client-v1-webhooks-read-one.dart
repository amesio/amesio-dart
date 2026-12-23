// Copyright (c) Amesio <support@amesio.com>

/// Get a webhook subscription by ID.

import '../command.dart';

/// Get a webhook subscription by ID.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.getWebhookSubscription
class ClientV1WebhooksReadOneCommand extends Command {
  /// Create a new [ClientV1WebhooksReadOneCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WebhooksReadOneCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/integrations/webhooks/{webhookId}',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
