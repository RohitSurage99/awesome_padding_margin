import 'package:flutter/widgets.dart';

/// Extension methods for adding margin to widgets
extension WidgetMarginX on Widget {
  /// Add equal margin to all sides
  Widget marginAll(double margin) =>
      Container(margin: EdgeInsets.all(margin), child: this);

  /// Add symmetric margin
  Widget marginSymmetric({double horizontal = 0.0, double vertical = 0.0}) =>
      Container(
          margin: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
          child: this);

  /// Add margin with custom sides
  Widget marginOnly({
    double left = 0.0,
    double top = 0.0,
    double right = 0.0,
    double bottom = 0.0,
  }) =>
      Container(
        margin: EdgeInsets.only(left: left, top: top, right: right, bottom: bottom),
        child: this,
      );

  /// No margin (for consistency/readability)
  Widget get marginZero => Container(margin: EdgeInsets.zero, child: this);

  /// Add margin from EdgeInsets
  Widget margin(EdgeInsetsGeometry margin) =>
      Container(margin: margin, child: this);

  /// Add margin with responsive values based on screen size
  Widget responsiveMargin(BuildContext context, {
    double? all,
    double? horizontal,
    double? vertical,
    double? left,
    double? top,
    double? right,
    double? bottom,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final scaleFactor = screenWidth / 375.0; // Base width for scaling (iPhone X)

    EdgeInsetsGeometry marginValue;
    if (all != null) {
      marginValue = EdgeInsets.all(all * scaleFactor);
    } else if (horizontal != null || vertical != null) {
      marginValue = EdgeInsets.symmetric(
        horizontal: (horizontal ?? 0) * scaleFactor,
        vertical: (vertical ?? 0) * scaleFactor,
      );
    } else {
      marginValue = EdgeInsets.only(
        left: (left ?? 0) * scaleFactor,
        top: (top ?? 0) * scaleFactor,
        right: (right ?? 0) * scaleFactor,
        bottom: (bottom ?? 0) * scaleFactor,
      );
    }

    return Container(margin: marginValue, child: this);
  }
}