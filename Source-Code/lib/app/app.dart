import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_theme.dart';
import 'app_dependencies.dart';
import 'router/app_router.dart';
import 'router/app_routes.dart';

/// Root widget configuring themes, routing, and top-level dependency lifecycle.
class FormlyApp extends StatefulWidget {
  const FormlyApp({
    this.dependencies,
    super.key,
  });

  final AppDependencies? dependencies;

  @override
  State<FormlyApp> createState() => _FormlyAppState();
}

class _FormlyAppState extends State<FormlyApp> {
  late final AppDependencies _dependencies;
  late final bool _ownsDependencies;
  late final AppRouter _router;

  @override
  void initState() {
    super.initState();
    _ownsDependencies = widget.dependencies == null;
    _dependencies = widget.dependencies ?? AppDependencies();
    _router = AppRouter(_dependencies);
  }

  @override
  void dispose() {
    if (_ownsDependencies) {
      _dependencies.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _dependencies.themeController,
      builder: (context, _) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _dependencies.themeController.themeMode,
          initialRoute: AppRoutes.home,
          onGenerateRoute: _router.onGenerateRoute,
        );
      },
    );
  }
}
