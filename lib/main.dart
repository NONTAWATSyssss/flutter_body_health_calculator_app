import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'views/splash_screen_ui.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp(textTheme: GoogleFonts.kanitTextTheme()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.textTheme});

  final TextTheme? textTheme;

  @override
  Widget build(BuildContext context) {
    final colors =
        ColorScheme.fromSeed(seedColor: const Color(0xffad4825)).copyWith(
      primary: const Color(0xffa23e1d),
      onPrimary: Colors.white,
      primaryContainer: const Color(0xffffdfc9),
      onPrimaryContainer: const Color(0xff713018),
      surface: const Color(0xfffffefd),
      onSurface: const Color(0xff302923),
      onSurfaceVariant: const Color(0xff685e56),
      outline: const Color(0xff96877a),
    );
    return MaterialApp(
      title: 'Body Health Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colors,
        textTheme: textTheme?.apply(
            bodyColor: colors.onSurface, displayColor: colors.onSurface),
        scaffoldBackgroundColor: const Color(0xfff8f5f0),
        dividerColor: const Color(0xffe3dcd2),
        elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          elevation: 0,
          minimumSize: const Size(48, 50),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        )),
        outlinedButtonTheme: OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(
          foregroundColor: colors.onSurfaceVariant,
          minimumSize: const Size(48, 48),
          side: BorderSide(color: colors.outline),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        )),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xfffcfaf7),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: colors.outline)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: colors.primary, width: 2)),
        ),
      ),
      home: const SplashScreenUi(),
    );
  }
}
