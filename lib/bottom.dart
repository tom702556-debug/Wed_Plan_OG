import 'package:flutter/material.dart';
import 'package:wed_plan_1/BudgetTracker.dart';
import 'package:wed_plan_1/Calendar.dart';
import 'package:wed_plan_1/Guestlist.dart';
import 'package:wed_plan_1/checklist.dart';
import 'package:wed_plan_1/homescreen.dart';

const Color _primaryColor = Color(0xFF667C8C);

class Bot extends StatefulWidget {
  const Bot({super.key});

  @override
  State<Bot> createState() => _BotState();
}

class _BotState extends State<Bot> {
  int indexnum = 0;
  final List<Widget> tabwidgets = [
    const Dash(),
    const Check(),
    const WeddingCalendarScreen(),
    const BudgetTrackerScreen(),
    const GuestListScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabwidgets[indexnum],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        currentIndex: indexnum,
        selectedItemColor: _primaryColor,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
        iconSize: 28,
        elevation: 8,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.checklist), label: "Checklist"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month_outlined), label: "Calendar"),
          BottomNavigationBarItem(icon: Icon(Icons.wallet), label: "Budget"),
          BottomNavigationBarItem(icon: Icon(Icons.people_alt), label: "Guests"),
        ],
        onTap: (int index) {
          setState(() {
            indexnum = index;
          });
        },
      ),
    );
  }
}
