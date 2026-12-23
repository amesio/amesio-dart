// Copyright (c) Amesio <support@amesio.com>

/// Get the authenticated user identity.

import '../command.dart';

/// Get the authenticated user identity.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.users.whoAmI
class ClientV1UsersWhoamiCommand extends Command {
  /// Create a new [ClientV1UsersWhoamiCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1UsersWhoamiCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/auth/whoami',
          method: 'get',
          headers: headers,
          params: params,
          query: query,
        );
}
