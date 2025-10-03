import 'package:flutter/widgets.dart';

/// Extension to convert widgets into slivers
extension WidgetSliverBoxX on Widget {
  /// Wraps the widget in a [SliverToBoxAdapter]
  Widget get sliverBox => SliverToBoxAdapter(child: this);
}
