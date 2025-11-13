import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:wed_plan_1/firebase_options.dart';
import 'package:wed_plan_1/splashscreen.dart';


final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( navigatorKey: navigatorKey, // ✅ Add this
      debugShowCheckedModeBanner: false,
      home: SplashScreen()
    );
  }
}

