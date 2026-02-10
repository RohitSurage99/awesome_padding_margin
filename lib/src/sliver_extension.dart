import 'package:flutter/widgets.dart';

/// Extension to convert widgets into slivers
extension WidgetSliverBoxX on Widget {
  /// Wraps the widget in a [SliverToBoxAdapter]
  Widget get sliverBox => SliverToBoxAdapter(child: this);

  /// Wraps the widget in a [SliverPadding]
  Widget sliverPadding(EdgeInsetsGeometry padding) =>
      SliverPadding(padding: padding, sliver: sliverBox);

  /// Wraps the widget in a [SliverOpacity]
  Widget sliverOpacity(double opacity) =>
      SliverOpacity(opacity: opacity, sliver: sliverBox);
}