import 'package:flutter/widgets.dart';

/// Extension methods for animating widgets
extension WidgetAnimationX on Widget {
  /// Animate with fade in
  Widget fadeIn({
    Duration duration = const Duration(milliseconds: 300),
    Curve curve = Curves.easeIn,
  }) {
    return TweenAnimationBuilder<double>(
      duration: duration,
      curve: curve,
      tween: Tween<double>(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: child,
        );
      },
      child: this,
    );
  }

  /// Animate with slide in from top
  Widget slideInFromTop({
    Duration duration = const Duration(milliseconds: 300),
    Curve curve = Curves.easeOut,
    double offset = 100.0,
  }) {
    return TweenAnimationBuilder<Offset>(
      duration: duration,
      curve: curve,
      tween: Tween<Offset>(begin: Offset(0, -offset / 100), end: Offset.zero),
      builder: (context, value, child) {
        return FractionalTranslation(
          translation: value,
          child: child,
        );
      },
      child: this,
    );
  }

  /// Animate with slide in from bottom
  Widget slideInFromBottom({
    Duration duration = const Duration(milliseconds: 300),
    Curve curve = Curves.easeOut,
    double offset = 100.0,
  }) {
    return TweenAnimationBuilder<Offset>(
      duration: duration,
      curve: curve,
      tween: Tween<Offset>(begin: Offset(0, offset / 100), end: Offset.zero),
      builder: (context, value, child) {
        return FractionalTranslation(
          translation: value,
          child: child,
        );
      },
      child: this,
    );
  }

  /// Animate with slide in from left
  Widget slideInFromLeft({
    Duration duration = const Duration(milliseconds: 300),
    Curve curve = Curves.easeOut,
    double offset = 100.0,
  }) {
    return TweenAnimationBuilder<Offset>(
      duration: duration,
      curve: curve,
      tween: Tween<Offset>(begin: Offset(-offset / 100, 0), end: Offset.zero),
      builder: (context, value, child) {
        return FractionalTranslation(
          translation: value,
          child: child,
        );
      },
      child: this,
    );
  }

  /// Animate with slide in from right
  Widget slideInFromRight({
    Duration duration = const Duration(milliseconds: 300),
    Curve curve = Curves.easeOut,
    double offset = 100.0,
  }) {
    return TweenAnimationBuilder<Offset>(
      duration: duration,
      curve: curve,
      tween: Tween<Offset>(begin: Offset(offset / 100, 0), end: Offset.zero),
      builder: (context, value, child) {
        return FractionalTranslation(
          translation: value,
          child: child,
        );
      },
      child: this,
    );
  }

  /// Animate with scale
  Widget scaleIn({
    Duration duration = const Duration(milliseconds: 300),
    Curve curve = Curves.elasticOut,
    double beginScale = 0.0,
  }) {
    return TweenAnimationBuilder<double>(
      duration: duration,
      curve: curve,
      tween: Tween<double>(begin: beginScale, end: 1.0),
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: child,
        );
      },
      child: this,
    );
  }
}