// Copyright (c) Amesio <support@amesio.com>

/// Book a service for a client.

import '../command.dart';

/// Book a service for a client.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.createWorkspaceBooking
class ClientV1WorkspacesCreateBookingCommand extends Command {
  /// Create a new [ClientV1WorkspacesCreateBookingCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  /// [body] is the request body.
  ClientV1WorkspacesCreateBookingCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
    dynamic body,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/bookings',
          method: 'post',
          headers: headers,
          params: params,
          query: query,
          body: body,
        );
}
