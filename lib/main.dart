import 'package:customerapp/home_screen.dart';
import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'login_screen.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const CameraStoreApp());
}

class CameraStoreApp extends StatelessWidget {
  const CameraStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Camera Store',
      theme: ThemeData(
        fontFamily: 'thmanyahsans',
        scaffoldBackgroundColor: AppColors.background,
      ),
      home:
      //const HomeScreen(),
      const LoginScreen(),
    );
  }
}
