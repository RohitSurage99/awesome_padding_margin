import 'package:awesome_padding_margin/awesome_extensions.dart';
import 'package:flutter/widgets.dart';

/// Extension methods for positioning widgets
extension WidgetPositioningX on Widget {
  /// Position the widget in a Stack
  Widget positioned({
    double? left,
    double? top,
    double? right,
    double? bottom,
    double? width,
    double? height,
  }) =>
      Positioned(
        left: left,
        top: top,
        right: right,
        bottom: bottom,
        width: width,
        height: height,
        child: this,
      );

  /// Position the widget at the top of a Stack
  Widget get positionedTop => Positioned(top: 0, left: 0, right: 0, child: this);

  /// Position the widget at the bottom of a Stack
  Widget get positionedBottom => Positioned(bottom: 0, left: 0, right: 0, child: this);

  /// Position the widget at the left of a Stack
  Widget get positionedLeft => Positioned(left: 0, top: 0, bottom: 0, child: this);

  /// Position the widget at the right of a Stack
  Widget get positionedRight => Positioned(right: 0, top: 0, bottom: 0, child: this);

  /// Position the widget at the top-left of a Stack
  Widget get positionedTopLeft => Positioned(top: 0, left: 0, child: this);

  /// Position the widget at the top-right of a Stack
  Widget get positionedTopRight => Positioned(top: 0, right: 0, child: this);

  /// Position the widget at the bottom-left of a Stack
  Widget get positionedBottomLeft => Positioned(bottom: 0, left: 0, child: this);

  /// Position the widget at the bottom-right of a Stack
  Widget get positionedBottomRight => Positioned(bottom: 0, right: 0, child: this);

  /// Position the widget at the center of a Stack
  Widget get positionedCenter => Positioned.fill(child: this.center);

  /// Wrap with SafeArea
  Widget get safeArea => SafeArea(child: this);
}