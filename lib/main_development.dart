import 'package:base_mvvm_riverpod/app.dart';
import 'package:base_mvvm_riverpod/config/dependencies.dart';
import 'package:base_mvvm_riverpod/utils/app_logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Development entrypoint using local/in-memory repositories.
///
/// Launch with: `flutter run -t lib/main_development.dart`
void main() {
  setupLogging();
  runApp(
    ProviderScope(
      overrides: developmentOverrides,
      child: const MainApp(),
    ),
  );
}
