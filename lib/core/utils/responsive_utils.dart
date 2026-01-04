import 'package:flutter/material.dart';

/// Responsive breakpoints for different device sizes
class Breakpoints {
  static const double mobileSmall = 320;
  static const double mobile = 480;
  static const double tablet = 768;
  static const double desktop = 1024;
  static const double desktopLarge = 1440;
}

/// Device type enum for responsive layouts
enum DeviceType { mobileSmall, mobile, tablet, desktop, desktopLarge }

/// Extension on BuildContext for easy access to responsive utilities
extension ResponsiveContext on BuildContext {
  /// Get screen width
  double get screenWidth => MediaQuery.of(this).size.width;

  /// Get screen height
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Check if device is in portrait mode
  bool get isPortrait =>
      MediaQuery.of(this).orientation == Orientation.portrait;

  /// Check if device is in landscape mode
  bool get isLandscape =>
      MediaQuery.of(this).orientation == Orientation.landscape;

  /// Get current device type based on screen width
  DeviceType get deviceType {
    final width = screenWidth;
    if (width < Breakpoints.mobileSmall) return DeviceType.mobileSmall;
    if (width < Breakpoints.mobile) return DeviceType.mobile;
    if (width < Breakpoints.tablet) return DeviceType.tablet;
    if (width < Breakpoints.desktop) return DeviceType.desktop;
    return DeviceType.desktopLarge;
  }

  /// Check if screen is mobile size
  bool get isMobile => screenWidth < Breakpoints.tablet;

  /// Check if screen is tablet size
  bool get isTablet =>
      screenWidth >= Breakpoints.tablet && screenWidth < Breakpoints.desktop;

  /// Check if screen is desktop size
  bool get isDesktop => screenWidth >= Breakpoints.desktop;

  /// Check if screen is small mobile
  bool get isSmallMobile => screenWidth < Breakpoints.mobile;

  /// Get responsive value based on screen size
  T responsive<T>({
    required T mobile,
    T? tablet,
    T? desktop,
    T? desktopLarge,
  }) {
    final width = screenWidth;
    if (width >= Breakpoints.desktopLarge && desktopLarge != null) {
      return desktopLarge;
    }
    if (width >= Breakpoints.desktop && desktop != null) {
      return desktop;
    }
    if (width >= Breakpoints.tablet && tablet != null) {
      return tablet;
    }
    return mobile;
  }

  /// Get responsive grid column count
  int get gridColumns {
    if (screenWidth >= Breakpoints.desktopLarge) return 6;
    if (screenWidth >= Breakpoints.desktop) return 4;
    if (screenWidth >= Breakpoints.tablet) return 3;
    if (screenWidth >= Breakpoints.mobile) return 2;
    return 2;
  }

  /// Get responsive padding
  double get responsivePadding {
    if (screenWidth >= Breakpoints.desktop) return 32;
    if (screenWidth >= Breakpoints.tablet) return 24;
    if (screenWidth >= Breakpoints.mobile) return 16;
    return 12;
  }

  /// Get responsive spacing
  double get responsiveSpacing {
    if (screenWidth >= Breakpoints.desktop) return 24;
    if (screenWidth >= Breakpoints.tablet) return 20;
    if (screenWidth >= Breakpoints.mobile) return 16;
    return 12;
  }

  /// Get responsive font size scale factor
  double get fontScaleFactor {
    if (screenWidth >= Breakpoints.desktop) return 1.15;
    if (screenWidth >= Breakpoints.tablet) return 1.1;
    return 1.0;
  }

  /// Get responsive card aspect ratio
  double get cardAspectRatio {
    if (screenWidth >= Breakpoints.desktop) return 1.0;
    if (screenWidth >= Breakpoints.tablet) return 0.9;
    return 0.85;
  }

  /// Get safe area padding
  EdgeInsets get safePadding => MediaQuery.of(this).padding;
}

/// Responsive widget that adapts to screen size
class ResponsiveBuilder extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= Breakpoints.desktop && desktop != null) {
          return desktop!;
        }
        if (constraints.maxWidth >= Breakpoints.tablet && tablet != null) {
          return tablet!;
        }
        return mobile;
      },
    );
  }
}

/// Responsive grid delegate for adaptive grids
class ResponsiveGridDelegate extends SliverGridDelegateWithFixedCrossAxisCount {
  ResponsiveGridDelegate({
    required int crossAxisCount,
    double mainAxisSpacing = 16,
    double crossAxisSpacing = 16,
    double childAspectRatio = 0.85,
  }) : super(
         crossAxisCount: crossAxisCount,
         mainAxisSpacing: mainAxisSpacing,
         crossAxisSpacing: crossAxisSpacing,
         childAspectRatio: childAspectRatio,
       );

  /// Create adaptive grid delegate based on screen width
  static SliverGridDelegate adaptive(
    BuildContext context, {
    int mobileColumns = 2,
    int tabletColumns = 3,
    int desktopColumns = 4,
    double spacing = 16,
    double aspectRatio = 0.85,
  }) {
    int columns;
    final width = MediaQuery.of(context).size.width;

    if (width >= Breakpoints.desktop) {
      columns = desktopColumns;
    } else if (width >= Breakpoints.tablet) {
      columns = tabletColumns;
    } else {
      columns = mobileColumns;
    }

    return SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: columns,
      mainAxisSpacing: spacing,
      crossAxisSpacing: spacing,
      childAspectRatio: aspectRatio,
    );
  }
}

/// Widget for responsive max width container
class MaxWidthContainer extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;
  final Alignment alignment;

  const MaxWidthContainer({
    super.key,
    required this.child,
    this.maxWidth = 1200,
    this.padding,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Container(
        constraints: BoxConstraints(maxWidth: maxWidth),
        padding: padding,
        child: child,
      ),
    );
  }
}

/// Responsive text that scales with screen size
class ResponsiveText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final double mobileFontSize;
  final double? tabletFontSize;
  final double? desktopFontSize;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const ResponsiveText({
    super.key,
    required this.text,
    this.style,
    required this.mobileFontSize,
    this.tabletFontSize,
    this.desktopFontSize,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    final fontSize = context.responsive<double>(
      mobile: mobileFontSize,
      tablet: tabletFontSize ?? mobileFontSize * 1.1,
      desktop: desktopFontSize ?? mobileFontSize * 1.2,
    );

    return Text(
      text,
      style: (style ?? const TextStyle()).copyWith(fontSize: fontSize),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

/// Responsive spacing widget
class ResponsiveSpacing extends StatelessWidget {
  final double mobileSize;
  final double? tabletSize;
  final double? desktopSize;
  final bool isHorizontal;

  const ResponsiveSpacing({
    super.key,
    required this.mobileSize,
    this.tabletSize,
    this.desktopSize,
    this.isHorizontal = false,
  });

  const ResponsiveSpacing.horizontal({
    super.key,
    required this.mobileSize,
    this.tabletSize,
    this.desktopSize,
  }) : isHorizontal = true;

  const ResponsiveSpacing.vertical({
    super.key,
    required this.mobileSize,
    this.tabletSize,
    this.desktopSize,
  }) : isHorizontal = false;

  @override
  Widget build(BuildContext context) {
    final size = context.responsive<double>(
      mobile: mobileSize,
      tablet: tabletSize ?? mobileSize * 1.25,
      desktop: desktopSize ?? mobileSize * 1.5,
    );

    return isHorizontal ? SizedBox(width: size) : SizedBox(height: size);
  }
}
