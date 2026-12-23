# Amesio

[![pub.dev](https://img.shields.io/pub/v/amesio)](https://pub.dev/packages/amesio)

Official Amesio Dart SDK.

📖 **[Documentation](https://amesio.com/business/docs/sdks/dart)** · 📦 **[pub.dev](https://pub.dev/packages/amesio)** · 🐙 **[Source](https://github.com/amesio/amesio-dart)**

## Install

On **pub.dev**: [`amesio`](https://pub.dev/packages/amesio)

```bash
dart pub add amesio
```

## Supported runtimes

Dart 3.4 or later, before Dart 4 (`pubspec.yaml`), and Flutter on such a Dart.

## Quick start

```dart
import 'dart:io';

import 'package:amesio/amesio.dart';

Future<void> main() async {
  final client = Client(apiKey: Platform.environment['AMESIO_API_KEY']);

  final result = await client.send(ClientV1UsersWhoamiCommand());

  print(result.body);

  client.close();
}
```

`package:amesio/amesio.dart` gives the latest API version, the same as `package:amesio/v1.dart` today. Import
`package:amesio/v1.dart` to stay on that version when a later one ships.

The client talks to `https://api.amesio.com` unless you pass `endpoint`.

## Authentication

| Option | Sent as | For |
|---|---|---|
| `apiKey` | `X-API-Key: <key>` | Server-side code acting for your own workspace. Never ship a key to a browser or an app. |
| `accessToken` | `Authorization: Bearer <token>` | An app's OAuth access token, for workspaces and people who installed it. |

Pass one or the other: both throw an `ArgumentError`. An API key cannot book, move or cancel a booking, charge, or add a client: those take an app's access token.

To send one request with another credential, pass `apiKey` or `accessToken` to `send`:

```dart
final result = await client.send(ClientV1UsersWhoamiCommand(), accessToken: '<user-access-token>');
```

A credential given to `send` replaces the client's for that request only.

## Errors

`send` throws a typed exception on a non-2xx answer (pass `raiseOnError: false` to get the result instead):
`ValidationException` (400), `UnauthorizedException` (401), `ForbiddenException` (403), `NotFoundException` (404),
`ConflictException` (409), `RateLimitException` (429) and `ServerException` (5xx), all extending `AmesioException`,
with `statusCode` and `body`, and all exported from `package:amesio/amesio.dart`.

```dart
try {
  await client.send(ClientV1WorkspacesReadWorkspaceBookingCommand(
    params: {'workspaceId': '<workspace-id>', 'bookingId': '<booking-id>'},
  ));
} on NotFoundException catch (e) {
  print(e.message);
}
```

## Pagination

A list answers `{ "items": [...], "nextCursor": "..." }`. Send the same command again with `cursor` set to
`nextCursor` until it is absent:

```dart
String? cursor;

do {
  final result = await client.send(ClientV1WorkspacesReadWorkspaceBookingsCommand(
    params: {'workspaceId': '<workspace-id>'},
    query: {'limit': 100, if (cursor != null) 'cursor': cursor},
  ));

  final page = result.body as Map<String, dynamic>;

  print(page['items']);

  cursor = page['nextCursor'] as String?;
} while (cursor != null);
```

For full usage and API reference, see the [documentation](https://amesio.com/business/docs/sdks/dart).

## Telemetry

Every request this SDK sends carries an `X-User-Agent` header naming the SDK and its version, for example
`amesio-dart/1.0.0`. Nothing else about the
machine it runs on is collected: never host names, internal IP addresses, directory paths, environment variables,
installed package lists, the language or runtime version, the operating system or the user.

Amesio uses this header only for maintaining API compatibility, debugging, and planning SDK deprecations. It keeps
only aggregate counts per software name and version, never stored with your account, API key or IP address. See the
[Privacy Policy](https://amesio.com/legal/privacy).

To turn it off, pass `telemetryDisabled: true` when you create the client, or set the environment variable
`AMESIO_TELEMETRY_DISABLED=1`. The web build has no environment, so only the
option works there.

```dart
final client = Client(
  apiKey: Platform.environment['AMESIO_API_KEY'],
  telemetryDisabled: true,
);
```

## License

[Apache 2.0](https://github.com/amesio/amesio-dart/blob/main/LICENSE)
