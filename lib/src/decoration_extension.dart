import 'package:flutter/widgets.dart';

/// Extension methods for widget decoration
extension WidgetDecorationX on Widget {
  /// Add background color
  Widget backgroundColor(Color color) =>
      Container(color: color, child: this);

  /// Add border radius
  Widget borderRadius(double radius) =>
      ClipRRect(borderRadius: BorderRadius.circular(radius), child: this);

  /// Add border
  Widget border({
    Color color = const Color(0xFF000000),
    double width = 1.0,
  }) =>
      Container(
        decoration: BoxDecoration(
          border: Border.all(color: color, width: width),
        ),
        child: this,
      );

  /// Add rounded rectangle with background color
  Widget roundedRectangle({
    Color? color,
    double radius = 8.0,
    BoxBorder? border,
    List<BoxShadow>? boxShadow,
    Gradient? gradient,
  }) =>
      Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(radius),
          border: border,
          boxShadow: boxShadow,
          gradient: gradient,
        ),
        child: this,
      );

  /// Add shadow
  Widget shadow({
    Color color = const Color(0x40000000),
    double blurRadius = 8.0,
    Offset offset = const Offset(0, 2),
  }) =>
      Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: color,
              blurRadius: blurRadius,
              offset: offset,
            ),
          ],
        ),
        child: this,
      );

  /// Add gradient background
  Widget gradient(Gradient gradient) =>
      Container(
        decoration: BoxDecoration(gradient: gradient),
        child: this,
      );
}