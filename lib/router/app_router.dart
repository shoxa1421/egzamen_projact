import 'package:egzamen_lesson/screens/home_screens/home_screen.dart';
import 'package:egzamen_lesson/screens/log_in_screen/log_in_screen.dart';
import 'package:egzamen_lesson/screens/main_screen/main_screen.dart';
import 'package:egzamen_lesson/screens/splash_screen/get_started_screen.dart';
import 'package:egzamen_lesson/screens/splash_screen/splash_screen.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings)  {
    switch (settings.name) {
           case '/splash':
        return MaterialPageRoute(builder: (context) => SplashScreen());
         case '/g':
        return MaterialPageRoute(builder: (context) => GetStartedScreen());
         case '/main':
        return MaterialPageRoute(builder: (context) => MainScreen());
        
       case '/home':
        return MaterialPageRoute(builder: (context) => HomeScreen());
      case '/login':
        return MaterialPageRoute(builder: (context) => LogInScreen());
      default:
        return MaterialPageRoute(
          builder: (context) =>
              Scaffold(body: Center(child: Text('bunday screen mavjud emas'))),
        );
    }
  }
}
