import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';

/// Responsive, keyboard-safe scaffold wrapper with centered max width on wide screens.
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    required this.body,
    this.title,
    this.actions,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.padding = const EdgeInsets.all(AppConstants.spacingMd),
    this.constrainWidth = true,
    this.appBar,
    super.key,
  });

  final Widget body;
  final String? title;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final EdgeInsetsGeometry padding;
  final bool constrainWidth;
  final PreferredSizeWidget? appBar;

  @override
  Widget build(BuildContext context) {
    final effectiveAppBar = appBar ??
        (title != null
            ? AppBar(
                title: Text(title!),
                actions: actions,
              )
            : null);

    Widget content = Padding(padding: padding, child: body);
    if (constrainWidth) {
      content = Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppConstants.maxContentWidth,
          ),
          child: content,
        ),
      );
    }

    return Scaffold(
      appBar: effectiveAppBar,
      resizeToAvoidBottomInset: true,
      body: SafeArea(child: content),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
