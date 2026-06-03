import 'package:flutter/material.dart';
import 'core/di/injection.dart';
import 'core/env/env_config.dart';
import 'app.dart';

import 'core/config/build_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set environment based on build config
  if (BuildConfig.isProduction) {
    EnvConfig.setEnvironment(AppEnvironment.production);
  } else {
    EnvConfig.setEnvironment(AppEnvironment.development);
  }

  // Initialize dependency injection
  await configureDependencies();

  runApp(const EmployeeApp());
}
