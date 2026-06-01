import 'package:flutter/material.dart';

// Blue-centric palette inspired by modern LMS dashboards
// Similar visual feel to Growly LMS ([Growly LMS dashboard](https://dribbble.com/shots/26996873-LMS-Dashboard-Web-App-Design-Growly)).

const lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: Color(0xFF1565C0), // strong blue
  onPrimary: Color(0xFFFFFFFF),
  primaryContainer: Color(0xFFE3F2FD), // soft blue container
  onPrimaryContainer: Color(0xFF0D47A1),
  secondary: Color(0xFF00ACC1), // teal accent
  onSecondary: Color(0xFF00363A),
  secondaryContainer: Color(0xFFE0F7FA),
  onSecondaryContainer: Color(0xFF004D53),
  tertiary: Color(0xFF5E35B1), // supporting violet for highlights
  onTertiary: Color(0xFFFFFFFF),
  tertiaryContainer: Color(0xFFEDE7F6),
  onTertiaryContainer: Color(0xFF311B92),
  error: Color(0xFFD32F2F),
  onError: Color(0xFFFFFFFF),
  errorContainer: Color(0xFFFFEBEE),
  onErrorContainer: Color(0xFFB71C1C),
  surface: Color(0xFFF7FAFF), // very light bluish background
  onSurface: Color(0xFF0F172A),
  surfaceContainerHighest: Color(0xFFE2EDFF),
  onSurfaceVariant: Color(0xFF64748B),
  outline: Color(0xFFCBD5E1),
  outlineVariant: Color(0xFFE2E8F0),
  shadow: Color(0xFF000000),
  scrim: Color(0xFF000000),
  inverseSurface: Color(0xFF0F172A),
  onInverseSurface: Color(0xFFE2E8F0),
  inversePrimary: Color(0xFF90CAF9),
);

const darkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: Color(0xFF90CAF9),
  onPrimary: Color(0xFF0B2138),
  primaryContainer: Color(0xFF1565C0),
  onPrimaryContainer: Color(0xFFE3F2FD),
  secondary: Color(0xFF4DD0E1),
  onSecondary: Color(0xFF002B30),
  secondaryContainer: Color(0xFF006064),
  onSecondaryContainer: Color(0xFFE0F7FA),
  tertiary: Color(0xFFB39DDB),
  onTertiary: Color(0xFF271654),
  tertiaryContainer: Color(0xFF4527A0),
  onTertiaryContainer: Color(0xFFEDE7F6),
  error: Color(0xFFEF9A9A),
  onError: Color(0xFF40000A),
  errorContainer: Color(0xFFB71C1C),
  onErrorContainer: Color(0xFFFFEBEE),
  surface: Color(0xFF020617), // deep navy background
  onSurface: Color(0xFFE2E8F0),
  surfaceContainerHighest: Color(0xFF1E293B),
  onSurfaceVariant: Color(0xFFCBD5E1),
  outline: Color(0xFF475569),
  outlineVariant: Color(0xFF1F2933),
  shadow: Color(0xFF000000),
  scrim: Color(0xFF000000),
  inverseSurface: Color(0xFFF7FAFF),
  onInverseSurface: Color(0xFF020617),
  inversePrimary: Color(0xFF1565C0),
);
