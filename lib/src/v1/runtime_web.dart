// Copyright (c) Amesio <support@amesio.com>

// On the web, where `dart:io` is missing. `runtime_io.dart` replaces it
// wherever `dart:io` exists.

/// A browser has no environment: only the client's `telemetryDisabled` option
/// turns `X-User-Agent` off there.
bool isTelemetryDisabledByEnvironment() => false;
