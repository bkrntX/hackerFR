import 'package:flutter/material.dart';

const ink = Color(0xFF112F33);
const ocean = Color(0xFF007266);
const mint = Color(0xFFABF4DA);
const paper = Color(0xFFF4F7F6);
const muted = Color(0xFF506669);
const line = Color(0xFFD5E1DF);
const titleStyle = TextStyle(
  color: ink,
  fontSize: 28,
  letterSpacing: -0.9,
  fontWeight: FontWeight.w800,
);
const noteStyle = TextStyle(color: muted, fontSize: 14, height: 1.45);

ThemeData screenTheme() {
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(16));
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(15),
    borderSide: const BorderSide(color: line),
  );
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: ocean,
    ).copyWith(primary: ocean, surface: Colors.white, onSurface: ink),
    scaffoldBackgroundColor: paper,
    dividerColor: line,
    appBarTheme: const AppBarThemeData(
      backgroundColor: paper,
      foregroundColor: ink,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: ink,
        fontSize: 21,
        fontWeight: FontWeight.w700,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: ocean,
        foregroundColor: Colors.white,
        shape: shape,
        minimumSize: const Size(64, 54),
        textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: ocean,
      foregroundColor: Colors.white,
      elevation: 3,
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: Colors.white,
      prefixIconColor: ocean,
      labelStyle: const TextStyle(color: muted),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: const BorderSide(color: ocean, width: 2),
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      shape: shape.copyWith(side: const BorderSide(color: line)),
    ),
  );
}

class ScreenBody extends StatelessWidget {
  final List<Widget> children;
  final double width;
  const ScreenBody({super.key, required this.children, this.width = 500});
  @override
  Widget build(BuildContext context) => SafeArea(
    child: SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 96),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: width),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ),
    ),
  );
}

class DisplayPanel extends StatelessWidget {
  final Widget child;
  const DisplayPanel({super.key, required this.child});
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(24),
      gradient: const LinearGradient(
        colors: [ink, Color(0xFF10574F)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: [
          for (final size in [112.0, 160.0, 208.0, 256.0])
            Positioned(
              right: 20 - size / 2,
              top: 8 - size / 2,
              child: IgnorePointer(
                child: Container(
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0x30ABF4DA)),
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: SizedBox(width: double.infinity, child: child),
          ),
        ],
      ),
    ),
  );
}

class Intro extends StatelessWidget {
  final IconData icon;
  final String title, description;
  const Intro(this.icon, this.title, this.description, {super.key});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: mint,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(icon, color: ink, size: 28),
      ),
      const SizedBox(height: 16),
      Text(title, style: titleStyle),
      const SizedBox(height: 5),
      Text(description, style: noteStyle),
      const SizedBox(height: 24),
    ],
  );
}
