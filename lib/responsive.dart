import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';

/// Breakpoints and fluid sizing used by every section.
///
/// `isMobile` keeps its original meaning (stack instead of side-by-side) so
/// existing layouts behave the same; `isPhone` is the narrower case where
/// type and spacing also have to shrink.
extension Responsive on BuildContext {
  double get screenW => MediaQuery.sizeOf(this).width;

  bool get isPhone => screenW < 600;
  bool get isTablet => screenW >= 600 && screenW < 900;
  bool get isMobile => screenW < 900;
  bool get isLaptop => screenW >= 900 && screenW < 1280;
  bool get isUltrawide => screenW >= 1600;

  /// Space between the content and the window edge.
  double get sidePad =>
      isPhone
          ? 18
          : isTablet
          ? 32
          : 40;

  /// Width the centred content column is allowed to reach.
  double get maxContent => isUltrawide ? 1400 : 1200;

  /// A size that grows smoothly with the viewport instead of jumping at a
  /// breakpoint. Used for headlines, which are the first thing to overflow.
  double fluid(double min, double max, {double from = 360, double to = 1440}) =>
      lerpDouble(min, max, ((screenW - from) / (to - from)).clamp(0.0, 1.0))!;
}
