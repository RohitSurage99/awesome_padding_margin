import 'package:flutter/widgets.dart';

/// Extension methods for aligning widgets
extension WidgetAlignmentX on Widget {
  /// Center the widget
  Widget get center => Center(child: this);

  /// Align the widget to the top
  Widget get alignTop => Align(alignment: Alignment.topCenter, child: this);

  /// Align the widget to the bottom
  Widget get alignBottom => Align(alignment: Alignment.bottomCenter, child: this);

  /// Align the widget to the left
  Widget get alignLeft => Align(alignment: Alignment.centerLeft, child: this);

  /// Align the widget to the right
  Widget get alignRight => Align(alignment: Alignment.centerRight, child: this);

  /// Align the widget with custom alignment
  Widget align(Alignment alignment) => Align(alignment: alignment, child: this);
}