// Copyright (c) Amesio <support@amesio.com>

/// Withdraw time off the app wrote.

import '../command.dart';

/// Withdraw time off the app wrote.
///
/// See: https://amesio.com/business/docs/api/operation/client.v1.staff.removeStaffTimeOff
class ClientV1StaffRemoveTimeOffCommand extends Command {
  /// Create a new [ClientV1StaffRemoveTimeOffCommand].
  ///
  /// [headers] are extra request headers; the client's `apiKey` or `accessToken` authenticates.
  /// [params] are path parameters.
  /// [query] are query string parameters.
  ClientV1StaffRemoveTimeOffCommand({
    Map<String, String> headers = const {},
    Map<String, String>? params,
    Map<String, dynamic>? query,
  }) : super(
          path: '/v1/workspaces/{workspaceId}/staff/{memberId}/time-off/{externalRef}',
          method: 'delete',
          headers: headers,
          params: params,
          query: query,
        );
}
