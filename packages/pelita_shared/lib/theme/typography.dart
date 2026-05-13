import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'tokens.dart';

class PType {
  static TextStyle serif({
    double size = 17,
    FontWeight weight = FontWeight.w500,
    Color color = PColors.ink,
    double height = 1.2,
    double letterSpacing = -0.005,
    FontStyle? fontStyle,
  }) {
    return GoogleFonts.crimsonPro(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing * size,
      fontStyle: fontStyle,
    );
  }

  static TextStyle sans({
    double size = 15,
    FontWeight weight = FontWeight.w400,
    Color color = PColors.ink,
    double height = 1.4,
    double letterSpacing = -0.005,
  }) {
    return GoogleFonts.dmMono(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing * size,
    );
  }

  static TextStyle mono({
    double size = 11,
    FontWeight weight = FontWeight.w500,
    Color color = PColors.mute,
    double letterSpacing = 0.10,
    double height = 1.3,
  }) {
    return GoogleFonts.ibmPlexMono(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing * size,
    );
  }

  static TextStyle eyebrow({Color color = PColors.mute}) => mono(
    size: 11,
    weight: FontWeight.w500,
    color: color,
    letterSpacing: 0.10,
  );
}
