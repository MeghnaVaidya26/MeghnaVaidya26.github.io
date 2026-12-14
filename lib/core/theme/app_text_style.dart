import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AppTextStyle {
  AppTextStyle._();


static TextTheme textTheme(ColorScheme color){

return GoogleFonts.interTextTheme(
  TextTheme(
        displayLarge: TextStyle(
          fontSize: 64,
          fontWeight: FontWeight.w800,
          letterSpacing: -2,
          height: 1.1,
          color: color.onSurface,
        ),
        displayMedium: TextStyle(
          fontSize: 48,
          fontWeight: FontWeight.w700,
          letterSpacing: -1.5,
          color: color.onSurface,
        ),
        displaySmall: TextStyle(
          fontSize: 40,
          fontWeight: FontWeight.w700,
          color: color.onSurface,
        ),
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          letterSpacing: -1,
          color: color.onSurface,
        ),
        headlineMedium: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w600,
          color: color.onSurface,
        ),
        titleLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: color.onSurface,
        ),
        titleMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: color.onSurface,
        ),
        bodyLarge: TextStyle(
          fontSize: 17,
          height: 1.8,
          color: color.onSurface,
        ),
        bodyMedium: TextStyle(
          fontSize: 15,
          height: 1.6,
          color: color.onSurface,
        ),
        bodySmall: TextStyle(
          fontSize: 13,
          height: 1.5,
          color: color.onSurfaceVariant,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: color.onSurface,
        ),
        labelMedium: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: color.onSurfaceVariant,
        ),
        labelSmall: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: color.onSurfaceVariant,
        ),
      ),
    

  
);
}
}