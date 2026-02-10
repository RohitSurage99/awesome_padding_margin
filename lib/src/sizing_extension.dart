import 'package:flutter/widgets.dart';

/// Extension methods for sizing widgets
extension WidgetSizingX on Widget {
  /// Set width for the widget
  Widget width(double width) => SizedBox(width: width, child: this);

  /// Set height for the widget
  Widget height(double height) => SizedBox(height: height, child: this);

  /// Set both width and height for the widget
  Widget size(double width, double height) => SizedBox(width: width, height: height, child: this);

  /// Set size as a square (same width and height)
  Widget square(double size) => SizedBox(width: size, height: size, child: this);

  /// Expand the widget to fill the available space
  Widget get expand => Expanded(child: this);

  /// Make the widget flexible with a flex factor
  Widget flexible([int flex = 1]) => Flexible(flex: flex, child: this);

  /// Constrain the widget with minimum and maximum sizes
  Widget constrain({
    double? minWidth,
    double? maxWidth,
    double? minHeight,
    double? maxHeight,
  }) => ConstrainedBox(
    constraints: BoxConstraints(
      minWidth: minWidth ?? 0,
      maxWidth: maxWidth ?? double.infinity,
      minHeight: minHeight ?? 0,
      maxHeight: maxHeight ?? double.infinity,
    ),
    child: this,
  );

  /// Set aspect ratio for the widget
  Widget aspectRatio(double aspectRatio) => AspectRatio(aspectRatio: aspectRatio, child: this);
}