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

  /// Add padding from EdgeInsets
  Widget padding(EdgeInsetsGeometry padding) =>
      Padding(padding: padding, child: this);

  /// Add padding with responsive values based on screen size
  Widget responsivePadding(BuildContext context, {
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

    EdgeInsetsGeometry paddingValue;
    if (all != null) {
      paddingValue = EdgeInsets.all(all * scaleFactor);
    } else if (horizontal != null || vertical != null) {
      paddingValue = EdgeInsets.symmetric(
        horizontal: (horizontal ?? 0) * scaleFactor,
        vertical: (vertical ?? 0) * scaleFactor,
      );
    } else {
      paddingValue = EdgeInsets.only(
        left: (left ?? 0) * scaleFactor,
        top: (top ?? 0) * scaleFactor,
        right: (right ?? 0) * scaleFactor,
        bottom: (bottom ?? 0) * scaleFactor,
      );
    }

    return Padding(padding: paddingValue, child: this);
  }
}