import 'dart:ui';

class AppColors {
  static const textColor = Color(0xFF808080);
  static const mainColor = Color(0xFF808080);
  static const green = Color(0xFF228C22);
  static const lavender = Color(0xFFE6E6FA);
  static const lavender2 = Color(0xFFF7f7f7);
  static const orange = Color(0xFFF06000);

  static const maincolor = Color(0xFFFFFFFF);
  static const mainBackColor =Color(0xFF1f2328);
  static const headerBackColor=Color(0xFF383838);
  static const bodyBackColor=Color(0xFF383838);
}

class ColorFilters {
  static final greyscale = ColorFilter.matrix(<double>[
    0.2126,
    0.2126,
    0.2126,
    0,
    0,
    0.2126,
    0.2126,
    0.2126,
    0,
    0,
    0.2126,
    0.2126,
    0.2126,
    0,
    0,
    0,
    0,
    0,
    1,
    0
  ]);
}