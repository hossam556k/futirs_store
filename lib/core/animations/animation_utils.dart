import 'package:flutter/material.dart';

/// Animation utilities and helper functions
class AnimationUtils {
  /// Create a fade-in animation controller
  static AnimationController createFadeController(
    TickerProvider vsync, {
    Duration duration = const Duration(milliseconds: 300),
  }) {
    return AnimationController(
      duration: duration,
      vsync: vsync,
    );
  }

  /// Create a scale animation controller
  static AnimationController createScaleController(
    TickerProvider vsync, {
    Duration duration = const Duration(milliseconds: 400),
  }) {
    return AnimationController(
      duration: duration,
      vsync: vsync,
    );
  }

  /// Create a slide animation controller
  static AnimationController createSlideController(
    TickerProvider vsync, {
    Duration duration = const Duration(milliseconds: 500),
  }) {
    return AnimationController(
      duration: duration,
      vsync: vsync,
    );
  }

  /// Create fade animation
  static Animation<double> createFadeAnimation(
    AnimationController controller, {
    Curve curve = Curves.easeInOut,
  }) {
    return Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: controller, curve: curve),
    );
  }

  /// Create scale animation
  static Animation<double> createScaleAnimation(
    AnimationController controller, {
    double begin = 0.0,
    double end = 1.0,
    Curve curve = Curves.easeInOut,
  }) {
    return Tween<double>(begin: begin, end: end).animate(
      CurvedAnimation(parent: controller, curve: curve),
    );
  }

  /// Create slide animation (horizontal)
  static Animation<Offset> createSlideAnimation(
    AnimationController controller, {
    Offset begin = const Offset(-1.0, 0.0),
    Offset end = Offset.zero,
    Curve curve = Curves.easeInOut,
  }) {
    return Tween<Offset>(begin: begin, end: end).animate(
      CurvedAnimation(parent: controller, curve: curve),
    );
  }
}
