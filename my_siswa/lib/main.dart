import 'package:flutter/material.dart';
import 'package:my_siswa/login_page/login.dart';
import 'package:my_siswa/login_page/splashScreen.dart';
import 'package:lottie/lottie.dart';
import 'package:another_flutter_splash_screen/another_flutter_splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Pakai named route biar bisa dipanggil dari Splashscreen
      routes: {
        '/': (context) => const Splashscreen(),
        '/animatedSplash': (context) => AnimatedSplash(),
        '/login': (context) => const Login(),
      },
    );
  }
}

// 🔹 Ini widget splash animasi (Lottie)
class AnimatedSplash extends StatelessWidget {
  const AnimatedSplash({super.key});

  @override
  Widget build(BuildContext context) {
    return FlutterSplashScreen.fadeIn(
      backgroundColor: Colors.white,
      duration: const Duration(milliseconds: 3000),
      childWidget: Center(
        child: SizedBox(
          width: 200,
          height: 200,
          child: Lottie.asset("assets/Loading.json"),
        ),
      ),
      nextScreen: const Login(),
    );
  }
}