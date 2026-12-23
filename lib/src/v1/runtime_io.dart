// Copyright (c) Amesio <support@amesio.com>

// Where `dart:io` exists: the Dart VM and Flutter's native targets.
// `runtime_web.dart` stands in on the web.

import 'dart:io' show Platform;

/// Whether `AMESIO_TELEMETRY_DISABLED` is `1` or `true` (any case, surrounding
/// whitespace ignored).
bool isTelemetryDisabledByEnvironment() {
  final flag = Platform.environment['AMESIO_TELEMETRY_DISABLED']?.trim().toLowerCase();

  return flag == '1' || flag == 'true';
}
