import 'package:flutter/material.dart';
import 'package:flutter_application_1/BudgetTracker.dart';
import 'package:flutter_application_1/Guestlist.dart';
import 'package:flutter_application_1/calendar.dart';

import 'package:flutter_application_1/checklist.dart';
import 'package:flutter_application_1/homescreen.dart';

class bot extends StatefulWidget {
  const bot({super.key});

  @override
  State<bot> createState() => _botState();
}

class _botState extends State<bot> {
  int indexnum = 0;
  List tabwidgets = [
    Dash(),
    Check(),
    WeddingCalendarScreen(),
    BudgetTrackerScreen(),
  GuestListScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedLabelStyle: TextStyle(color: Colors.black),
        unselectedLabelStyle: TextStyle(color: Colors.black),
        backgroundColor: Colors.white,
        useLegacyColorScheme: false,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.checklist),

            label: "Checklist",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            label: "Calendar",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.wallet), label: "Budget"),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_alt),
            label: "Guests",
          ),
        ],
        currentIndex: indexnum,
        iconSize: 30,

        onTap: (int index) {
          setState(() {
            indexnum = index;
          });
          (() {});
        },
      ),

      body: tabwidgets.elementAt(indexnum),
    );
  }
}
