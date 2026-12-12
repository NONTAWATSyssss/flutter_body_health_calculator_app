import 'package:flutter_body_health_calculator_app/views/home_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'about_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeUi()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffa14624),
      body: SafeArea(
          child: Center(
              child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const HealthArtwork(size: 136),
          const SizedBox(height: 24),
          const Text('Body Health Calculator',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 28),
          const SizedBox.square(
              dimension: 22,
              child: CircularProgressIndicator(
                  color: Color(0xffffdfb3),
                  strokeWidth: 2.5,
                  semanticsLabel: 'กำลังเปิดแอป')),
        ]),
      ))),
    );
  }
}
