import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:my_first_project/firebase_options.dart';
import 'core/theme/app_theme.dart';
import 'routes/app_routes.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(const AuthApp());
}
class AuthApp extends StatelessWidget {
  const AuthApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Auth UI',
      theme: AppTheme.light,
      initialRoute: AppRoutes.addData,
      onGenerateRoute: AppRoutes.generate,
    );
  }
}
