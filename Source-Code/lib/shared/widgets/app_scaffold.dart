import 'package:flutter/material.dart';

import '../../core/theme/theme.dart';

/// Responsive, keyboard-safe scaffold wrapper with centered max width on wide screens
/// and adaptive padding on narrow/tablet viewports.
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    required this.body,
    this.title,
    this.actions,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.padding,
    this.constrainWidth = true,
    this.appBar,
    super.key,
  });

  final Widget body;
  final String? title;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final EdgeInsetsGeometry? padding;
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

    return Scaffold(
      appBar: effectiveAppBar,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: padding != null
            ? LayoutBuilder(
                builder: (context, constraints) {
                  Widget content = Padding(padding: padding!, child: body);
                  if (constrainWidth) {
                    content = Align(
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: AppBreakpoints.maxContentWidthFor(
                            constraints.maxWidth,
                          ),
                        ),
                        child: content,
                      ),
                    );
                  }
                  return content;
                },
              )
            : ResponsiveContent(
                constrainWidth: constrainWidth,
                child: body,
              ),
      ),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
