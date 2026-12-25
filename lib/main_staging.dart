import 'package:base_mvvm_riverpod/app.dart';
import 'package:base_mvvm_riverpod/config/dependencies.dart';
import 'package:base_mvvm_riverpod/utils/app_logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logging/logging.dart';

/// Staging entrypoint using remote repositories backed by `ApiClient`.
///
/// Launch with: `flutter run -t lib/main_staging.dart`
void main() {
  setupLogging(level: Level.INFO);
  runApp(
    ProviderScope(
      overrides: stagingOverrides,
      child: const MainApp(),
    ),
  );
}
