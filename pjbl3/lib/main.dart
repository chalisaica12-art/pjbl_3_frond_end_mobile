import 'package:flutter/material.dart';
import 'Splash1.dart';
import 'Register.dart';
import 'Login.dart';
import 'Home.dart';
import 'Kategori.dart';
import 'Splash2loading.dart';
import 'Soal1.dart'; 
import 'Soal2.dart';
import 'Soal3.dart'; 
import 'Soal4.dart'; 
import 'Soal5.dart'; 
import 'Score.dart';
import 'Profile.dart';
import 'Editprofile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Auth App',
      theme: ThemeData(
        primarySwatch: Colors.red,
        fontFamily: 'Roboto',
      ),

      // HALAMAN PERTAMA SAAT APP DIBUKA
      initialRoute: '/Splash1',

      // ROUTE APLIKASI (untuk halaman tanpa parameter)
      routes: {
        '/Splash1': (context) => const Splash1(),
        '/Register': (context) => const Register(),
        '/Login': (context) => const Login(),
        '/Home': (context) => const Home(),
        '/Kategori': (context) => Kategori(
  onBack: () {
    Navigator.pop(context);
  },
),
        '/Splash2loading': (context) => const Splash2loading(),
        '/Soal1': (context) => const Soal1(),
        '/Score': (context) => const Score(),
        '/Profile': (context) => Profile(
  onBack: () {
    Navigator.pop(context);
  },
),
        '/Editprofile': (context) => const Editprofile(), 
      },

      // ROUTE DENGAN PARAMETER (gunakan onGenerateRoute)
      onGenerateRoute: (settings) {
        // Handle route untuk quiz screen 2 dengan parameter
        if (settings.name == '/Soal2') {
  return MaterialPageRoute(
    builder: (context) => const Soal2(), //  Langsung tanpa parameter
    settings: settings, //  Teruskan settings agar arguments bisa diambil
  );
}
        
        if (settings.name == '/Soal3') {
  return MaterialPageRoute(
    builder: (context) => const Soal3(), //  Langsung tanpa parameter
    settings: settings, //  Teruskan settings agar arguments bisa diambil
  );
}
        
        if (settings.name == '/Soal4') {
  return MaterialPageRoute(
    builder: (context) => const Soal4(), //  Langsung tanpa parameter
    settings: settings, //  Teruskan settings agar arguments bisa diambil
  );
}
        if (settings.name == '/Soal5') {
  return MaterialPageRoute(
    builder: (context) => const Soal5(), // Langsung tanpa parameter
    settings: settings, // Teruskan settings agar arguments bisa diambil
  );
}
        
        // Handle route untuk result/score dengan parameter
        if (settings.name == '/result') {
          final args = settings.arguments as Map<String, dynamic>?;
          return MaterialPageRoute(
            builder: (context) => Score(  
              totalMinutes: args?['totalMinutes'] ?? 0,
              totalSeconds: args?['totalSeconds'] ?? 0,
              correctAnswers: args?['correctAnswers'] ?? 0,
              totalQuestions: args?['totalQuestions'] ?? 5,
            ),
          );
        }
        
        // Jika route tidak ditemukan
        return null;
      },
    );
  }
}