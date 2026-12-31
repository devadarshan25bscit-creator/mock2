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
    this.initialRoute = AppRoutes.splash,
    super.key,
  });

  final AppDependencies? dependencies;
  final String initialRoute;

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
          builder: (context, child) {
            final media = MediaQuery.of(context);
            final clampedScaler = media.textScaler.clamp(
              minScaleFactor: 0.85,
              maxScaleFactor: 2.0,
            );
            return MediaQuery(
              data: media.copyWith(textScaler: clampedScaler),
              child: child ?? const SizedBox.shrink(),
            );
          },
          initialRoute: widget.initialRoute,
          onGenerateInitialRoutes: (routeName) => [
            _router.onGenerateRoute(RouteSettings(name: routeName)),
          ],
          onGenerateRoute: _router.onGenerateRoute,
        );
      },
    );
  }
}
