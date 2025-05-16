import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class Themes {
  static Color primaryColor = const Color(0xFF6913D8);
  static Color blackColor = const Color(0xFF000000);
  static Color whiteColor = const Color(0xFFFFFFFF);
  static Color backgroundColor = const Color(0xFFF5F5F5);
  static Color grayColor = const Color(0xFF888888);
  static Color goldColor = const Color(0xFFF9E25D);
  static Color greenColor = const Color(0xFF329f5b);
  static Color redColor = const Color(0xFFFF006E);
  static Color charcoalColor = const Color(0xFF3D5467);

  static EdgeInsets scaffoldPadding = const EdgeInsets.symmetric(
    horizontal: 10,
  );

  static EdgeInsets containerPadding = const EdgeInsets.symmetric(
    horizontal: 10,
    vertical: 10,
  );

  static AppBarTheme appBarTheme = AppBarTheme(
    centerTitle: true,
    backgroundColor: Themes.whiteColor,
    foregroundColor: Themes.blackColor,
    titleTextStyle: baseTextStyle.copyWith(
      color: Themes.blackColor,
      fontSize: 16,
    ),
    elevation: 0,
  );

  static TextTheme textTheme = GoogleFonts.plusJakartaSansTextTheme();

  static TextStyle baseTextStyle = GoogleFonts.plusJakartaSans().copyWith(
    overflow: TextOverflow.ellipsis,
  );

  static TextStyle headingStyle = baseTextStyle.merge(
    GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700, fontSize: 20),
  );

  static TextStyle titleStyle = baseTextStyle.merge(
    GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600, fontSize: 18),
  );

  static TextStyle subtitleStyle = baseTextStyle.merge(
    GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w500),
  );
}
