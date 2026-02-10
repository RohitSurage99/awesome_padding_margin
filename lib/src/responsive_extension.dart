import 'package:flutter/widgets.dart';

/// Extension methods for responsive widgets
extension WidgetResponsiveX on Widget {
  /// Show different widgets based on screen width
  Widget responsive({
    Widget? mobile,
    Widget? tablet,
    Widget? desktop,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 1200 && desktop != null) {
          return desktop;
        } else if (constraints.maxWidth >= 800 && tablet != null) {
          return tablet;
        } else if (mobile != null) {
          return mobile;
        }
        return this;
      },
    );
  }

  /// Show/hide based on screen width
  Widget visibleOn({
    bool mobile = true,
    bool tablet = true,
    bool desktop = true,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 800;
        final isTablet = constraints.maxWidth >= 800 && constraints.maxWidth < 1200;
        final isDesktop = constraints.maxWidth >= 1200;

        if ((isMobile && mobile) || (isTablet && tablet) || (isDesktop && desktop)) {
          return this;
        }
        return const SizedBox.shrink();
      },
    );
  }

  /// Scale the widget based on screen size
  Widget scaled(BuildContext context, {double baseWidth = 375.0}) {
    final screenWidth = MediaQuery.of(context).size.width;
    final scaleFactor = screenWidth / baseWidth;

    return Transform.scale(
      scale: scaleFactor,
      child: this,
    );
  }
}