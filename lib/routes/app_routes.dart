import 'package:flutter/material.dart';
import 'package:my_first_project/screens/add_data_firestore.dart';
import 'package:my_first_project/screens/main_screen.dart';
import 'package:my_first_project/screens/me_screen.dart';
import 'package:my_first_project/screens/notes_screen.dart';
import 'package:my_first_project/screens/progress_screen.dart';
import 'package:my_first_project/screens/tasks_screen.dart';
import '../screens/auth/reser_password_screen.dart';
import '../screens/auth/welcome_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/signup_screen.dart';
import '../screens/auth/forgot_password_screen.dart';
import '../screens/auth/otp_screen.dart';
import '../screens/auth/success_screen.dart';
class AppRoutes {
  static const welcome = '/';
  static const login = '/login';
  static const signup = '/signup';
  static const forgot = '/forgot';
  static const otp = '/otp';
  static const reset = '/reset';
  static const main = '/main';
  static const task = '/task';
  static const progress = '/progress';
  static const notes = '/notes';
  static const me = '/me';
  static const addData = '/add';


  static const success = '/success';


  static Route<dynamic> generate(RouteSettings settings) {
    switch (settings.name) {
      case login: return MaterialPageRoute(builder: (_) => const LoginScreen());
      case signup: return MaterialPageRoute(builder: (_) => const SignupScreen());
      case forgot: return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
      case otp: return MaterialPageRoute(builder: (_) => const OtpScreen());
      case reset: return MaterialPageRoute(builder: (_) => const ResetPasswordScreen());
      case success: return MaterialPageRoute(builder: (_) => const SuccessScreen());
      case main : return MaterialPageRoute(builder: (_) => const MainScreen());
      case task : return MaterialPageRoute(builder: (_) => const TasksScreen());
      case notes : return MaterialPageRoute(builder: (_) => const NotesScreen());
      case progress : return MaterialPageRoute(builder: (_) => const ProgressScreen());
      case me : return MaterialPageRoute(builder: (_) => const MeScreen());
      case addData : return MaterialPageRoute(builder: (_) => AddDataFirestore());
      default: return MaterialPageRoute(builder: (_) => const WelcomeScreen());
    }
  }
}