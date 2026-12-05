import 'package:material_ui/material_ui.dart';

import '../constants/app_constants.dart';

/// Responsive breakpoint utilities for adaptive layouts across phones, tablets, and web.
class Responsive {
  Responsive._();

  static const double mobileMaxWidth = 600;
  static const double tabletMaxWidth = 1024;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < mobileMaxWidth;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= mobileMaxWidth && width < tabletMaxWidth;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tabletMaxWidth;

  /// Returns an adaptive horizontal padding value based on screen width.
  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= tabletMaxWidth) return 32;
    if (width >= mobileMaxWidth) return 24;
    return AppConstants.spacingLg;
  }

  /// Returns grid column count for responsive grids.
  static int gridColumns(BuildContext context, {int mobile = 1}) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= tabletMaxWidth) return 3;
    if (width >= mobileMaxWidth) return 2;
    return mobile;
  }

  /// Constrains wide screens while keeping mobile full-width.
  static Widget centeredContainer({
    required Widget child,
    double maxWidth = AppConstants.maxContentWidth,
  }) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
