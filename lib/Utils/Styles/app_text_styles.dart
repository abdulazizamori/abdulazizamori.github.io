import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  static TextStyle bold16(context, {Color? color}) {
    return GoogleFonts.montserrat(
      color: color ?? Colors.white,
      fontSize: getResponsiveFontSize(context, fontSize: 16),
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle regular16(context, {Color? color}) {
    return GoogleFonts.montserrat(
      color: color ?? Colors.white,
      fontSize: getResponsiveFontSize(context, fontSize: 16),
      fontWeight: FontWeight.normal,
    );
  }

  static TextStyle bold18(context, {Color? color}) {
    return GoogleFonts.montserrat(
      color: color ?? Colors.white,
      fontSize: getResponsiveFontSize(context, fontSize: 18),
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle regular18(context, {Color? color}) {
    return GoogleFonts.montserrat(
      color: color ?? Colors.white,
      fontSize: getResponsiveFontSize(context, fontSize: 18),
      fontWeight: FontWeight.normal,
    );
  }

  static TextStyle bold24(context, {Color? color}) {
    return GoogleFonts.montserrat(
      color: color ?? Colors.white,
      fontSize: getResponsiveFontSize(context, fontSize: 20),
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle regular24(context, {Color? color}) {
    return GoogleFonts.montserrat(
      color: color ?? Colors.white,
      fontSize: getResponsiveFontSize(context, fontSize: 20),
      fontWeight: FontWeight.normal,
    );
  }

  static TextStyle bold30(context, {Color? color}) {
    return GoogleFonts.montserrat(
      color: color ?? Colors.white,
      fontSize: getResponsiveFontSize(context, fontSize: 28),
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle regular30(context, {Color? color}) {
    return GoogleFonts.montserrat(
      color: color ?? Colors.white,
      fontSize: getResponsiveFontSize(context, fontSize: 28),
      fontWeight: FontWeight.normal,
    );
  }
}

double getResponsiveFontSize(BuildContext context, {required double fontSize}) {
  double width = MediaQuery.of(context).size.width;
  if (width < 400) {
    return fontSize - 6;
  } else if (width < 600) {
    return fontSize - 4;
  } else if (width < 900) {
    return fontSize - 3;
  } else if (width < 1000) {
    return fontSize - 2;
  } else if (width < 1200) {
    return fontSize - 1;
  } else {
    return fontSize;
  }
  // double scaleFactor = getScaleFactor(context);
  // double responsiveFontSize = fontSize * scaleFactor;

  // double lowerLimit = fontSize * .7;
  // double upperLimit = fontSize * 1.2;

  // return responsiveFontSize.clamp(lowerLimit, upperLimit);
}

double getScaleFactor(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  if (width < 600) {
    return width / 350;
  } else if (width < 1200) {
    return width / 750;
  } else {
    return width / 1920;
  }
}
