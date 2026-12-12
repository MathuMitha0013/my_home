import 'dart:developer' as dev;

/// Lightweight internal logger (`MASTER_SPEC.md` §3 — avoids raw `print`).
abstract final class AppLogger {
  static void info(String tag, String message) {
    dev.log(message, name: 'MY_HOME/$tag');
  }

  static void error(
    String tag,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    dev.log(
      message,
      name: 'MY_HOME/$tag',
      error: error,
      stackTrace: stackTrace,
    );
  }
}
