import 'package:flutter/widgets.dart';

/// Extension methods for widget visibility
extension WidgetVisibilityX on Widget {
  /// Set opacity for the widget
  Widget opacity(double opacity) => Opacity(opacity: opacity, child: this);

  /// Make the widget invisible (opacity 0)
  Widget get invisible => opacity(0.0);

  /// Make the widget semi-transparent (opacity 0.5)
  Widget get semiTransparent => opacity(0.5);

  /// Conditionally show the widget
  Widget visible(bool visible, {Widget? replacement}) =>
      visible ? this : (replacement ?? const SizedBox.shrink());

  /// Clip the widget with a rectangle
  Widget clipRect() => ClipRect(child: this);

  /// Clip the widget with an oval
  Widget clipOval() => ClipOval(child: this);

  /// Clip the widget with a custom path
  Widget clipPath(CustomClipper<Path> clipper) => ClipPath(clipper: clipper, child: this);

  /// Clip the widget with rounded corners
  Widget clipRRect(BorderRadius borderRadius) =>
      ClipRRect(borderRadius: borderRadius, child: this);
}