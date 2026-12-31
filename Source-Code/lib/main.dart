import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'app/app_dependencies.dart';
import 'features/guides/guides.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Enable clean edge-to-edge rendering on modern Android versions.
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ),
  );

  final preferences = await SharedPreferences.getInstance();
  final dependencies = AppDependencies(
    guidesStorage: SharedPreferencesGuidesStorage(preferences),
  );

  runApp(FormlyApp(dependencies: dependencies));
}
