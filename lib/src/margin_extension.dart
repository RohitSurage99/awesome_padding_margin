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
}
