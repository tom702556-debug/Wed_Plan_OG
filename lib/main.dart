import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/BudgetTracker.dart';
import 'package:flutter_application_1/Guestlist.dart';
import 'package:flutter_application_1/Registerpage.dart';
import 'package:flutter_application_1/bottom.dart';
import 'package:flutter_application_1/calendar.dart';
import 'package:flutter_application_1/checklist.dart';
import 'package:flutter_application_1/dashboard.dart';
import 'package:flutter_application_1/firebase_options.dart';
import 'package:flutter_application_1/forgotpass.dart';
import 'package:flutter_application_1/homescreen.dart';
import 'package:flutter_application_1/login.dart';
import 'package:flutter_application_1/notes.dart';
import 'package:flutter_application_1/profile.dart';
import 'package:flutter_application_1/splashscreen.dart';
import 'package:flutter_application_1/vendormanage.dart';



void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen()
    );
  }
}

