import 'package:flutter/widgets.dart';

/// Extension methods for adding padding to widgets
extension WidgetPaddingX on Widget {
  /// Add equal padding to all sides
  Widget paddingAll(double padding) =>
      Padding(padding: EdgeInsets.all(padding), child: this);

  /// Add symmetric padding
  Widget paddingSymmetric({double horizontal = 0.0, double vertical = 0.0}) =>
      Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
          child: this);

  /// Add padding with custom sides
  Widget paddingOnly({
    double left = 0.0,
    double top = 0.0,
    double right = 0.0,
    double bottom = 0.0,
  }) =>
      Padding(
        padding: EdgeInsets.only(left: left, top: top, right: right, bottom: bottom),
        child: this,
      );

  /// No padding (for consistency/readability)
  Widget get paddingZero => Padding(padding: EdgeInsets.zero, child: this);
}
