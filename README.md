# Project Rules

These rules must be followed in all code generation and modifications:

## 1. Language - Kurdish Sorani

- All user-facing text (labels, buttons, messages, hints, titles, descriptions, etc.) must be written in **Kurdish Sorani** (کوردی سۆرانی).
- Use right-to-left (RTL) text direction where applicable.

## 2. Font - Noto Kufi Arabic

- Every text widget must use the **Noto Kufi Arabic** font from the `google_fonts` package.
- Import: `import 'package:google_fonts/google_fonts.dart';`
- Usage example:
  ```dart
  Text(
    'نموونە',
    style: GoogleFonts.notoKufiArabic(),
  )
  ```
- When defining a theme, set the default text theme to Noto Kufi Arabic:
  ```dart
  theme: ThemeData(
    textTheme: GoogleFonts.notoKufiArabicTextTheme(),
  )
  ```
- The `google_fonts` package must be added to `pubspec.yaml` dependencies.
