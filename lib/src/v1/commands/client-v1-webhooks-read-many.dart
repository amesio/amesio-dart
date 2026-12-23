// Copyright (c) Amesio <support@amesio.com>

/// List all webhook subscriptions.

import '../command.dart';

/// List all webhook subscriptions.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.listWebhookSubscriptions
class ClientV1WebhooksReadManyCommand extends Command {
  /// Create a new [ClientV1WebhooksReadManyCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1WebhooksReadManyCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/integrations/webhooks',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
