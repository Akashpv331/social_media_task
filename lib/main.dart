import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:main_project_ziya/firebase_options.dart';
import 'package:main_project_ziya/view/screens/Initial_page.dart';
import 'package:main_project_ziya/view/screens/Reset_password.dart';
import 'package:main_project_ziya/view/screens/socialmedia_page.dart';
import 'package:main_project_ziya/view/screens/login_page.dart';
import 'package:main_project_ziya/view/screens/verification_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, 
  );
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.amber,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => Splashscreen(),
        '/loginp': (context) => LoginScreen(),
        '/homepage': (context) => HomePage(),
        '/otp': (_) => OtpVerificationScreen(),
      '/reset': (_) => ResetPasswordScreen(),
      '/login': (_) => LoginScreen(),
      },
    );
  }
}
