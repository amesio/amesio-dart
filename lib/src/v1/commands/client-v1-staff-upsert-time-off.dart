// Copyright (c) Amesio <support@amesio.com>

/// Write a staff member's time off under the app's own reference.

import '../command.dart';

/// Write a staff member's time off under the app's own reference.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.staff.upsertStaffTimeOff
class ClientV1StaffUpsertTimeOffCommand extends Command {
  /// Create a new [ClientV1StaffUpsertTimeOffCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  /// [body] is the request body.
  ClientV1StaffUpsertTimeOffCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
    dynamic body,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/staff/{memberId}/time-off/{externalRef}',
          method: 'put',
          headers: headers,
          params: params,
          query: query,
          body: body,
        );
}
