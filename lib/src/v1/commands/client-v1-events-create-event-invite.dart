// Copyright (c) Amesio <support@amesio.com>

/// Invite a user to an event.

import '../command.dart';

/// Invite a user to an event.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.events.createEventInvite
class ClientV1EventsCreateEventInviteCommand extends Command {
  /// Create a new [ClientV1EventsCreateEventInviteCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  /// [body] is the request body.
  ClientV1EventsCreateEventInviteCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
    dynamic body,
  }) : super(
          path: '/v1/events/{eventId}/invites',
          method: 'post',
          headers: headers,
          params: params,
          query: query,
          body: body,
        );
}
