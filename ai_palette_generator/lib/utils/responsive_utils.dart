import 'package:flutter/material.dart';

class ResponsiveUtils {
  /// Check if device is mobile (< 600 width)
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 600;
  }

  /// Check if device is tablet (600-1200 width)
  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width >= 600 &&
        MediaQuery.of(context).size.width < 1200;
  }

  /// Check if device is desktop (> 1200 width)
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= 1200;
  }

  /// Get responsive font size based on device width
  static double getResponsiveFontSize(
    BuildContext context, {
    required double mobileSize,
    required double tabletSize,
    required double desktopSize,
  }) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return mobileSize;
    if (width < 1200) return tabletSize;
    return desktopSize;
  }

  /// Get responsive padding based on device width
  static double getResponsivePadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return 12;
    if (width < 1200) return 20;
    return 28;
  }

  /// Get responsive spacing
  static double getResponsiveSpacing(BuildContext context,
      {required double mobileValue,
      required double tabletValue,
      required double desktopValue}) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return mobileValue;
    if (width < 1200) return tabletValue;
    return desktopValue;
  }

  /// Get number of grid columns
  static int getGridColumns(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return 1;
    if (width < 1200) return 2;
    return 3;
  }

  /// Get screen width
  static double getWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Get screen height
  static double getHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// Check if in landscape
  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  /// Check if in portrait
  static bool isPortrait(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.portrait;
  }

  /// Get safe area padding
  static EdgeInsets getSafePadding(BuildContext context) {
    return MediaQuery.of(context).padding;
  }

  /// Get device padding including safe area
  static EdgeInsets getViewPadding(BuildContext context) {
    return MediaQuery.of(context).viewPadding;
  }
}
