import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:wed_plan_1/BudgetTracker.dart';
import 'package:wed_plan_1/Guestlist.dart';
import 'package:wed_plan_1/booked.dart';
import 'package:wed_plan_1/checklist.dart';
import 'package:wed_plan_1/grandmanorvenue.dart';
import 'package:wed_plan_1/notes.dart';
import 'package:wed_plan_1/profile.dart';
import 'package:wed_plan_1/vendormanage.dart';


class Dash extends StatefulWidget {
  const Dash({super.key});

  @override
  State<Dash> createState() => _DashState();
}

class _DashState extends State<Dash> {
  final Color primaryColor = const Color(0xFF667C8C);
  final Color secondaryColor = Colors.white;
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  List<Map<String, dynamic>> _searchResults = [];

  final List<Map<String, dynamic>> _allItems = [
    {'title': 'Guests', 'screen': const GuestListScreen()},
    {'title': 'Vendors', 'screen': const Vendors()},
    {'title': 'Budget', 'screen': const BudgetTrackerScreen()},
    {'title': 'Checklist', 'screen': const Check()},
    {'title': 'Calendar', 'screen': const NotesScreen()},
    {'title': 'Inspiration', 'screen': const NotesScreen()},
    {'title': 'Venue Tour', 'screen': const NotesScreen()},
    {'title': 'Cake Tasting', 'screen': const NotesScreen()},
    {'title': 'Photographer Consultation', 'screen': const NotesScreen()},
  ];

  List<Icon> ic = [
    const Icon(Icons.people_alt_sharp, color: Colors.white),
    const Icon(Icons.shopping_bag_rounded, color: Colors.white),
    const Icon(Icons.apartment_sharp, color: Colors.white),
    const Icon(Icons.checklist_outlined, color: Colors.white),
    const Icon(Icons.calendar_month, color: Colors.white),
    const Icon(Icons.favorite_outlined, color: Colors.white),
  ];

  List<Widget> lead = [
    ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF667C8C)),
      child: const Text("Upcoming", style: TextStyle(color: Colors.white)),
    ),
    ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF667C8C)),
      child: const Text("Upcoming", style: TextStyle(color: Colors.white)),
    ),
    ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
      child: const Text("Completed", style: TextStyle(color: Colors.white)),
    ),
  ];

  List<Widget> time = const [Text("11:00 am"), Text("1:00 pm"), Text("4:00 pm")];

  List<Widget> titl = const [
    Text("Venue Tour", style: TextStyle(fontWeight: FontWeight.bold)),
    Text("Cake Tasting", style: TextStyle(fontWeight: FontWeight.bold)),
    Text("Photographer Consultation", style: TextStyle(fontWeight: FontWeight.bold)),
  ];

  List<Widget> subtit = const [
    Text("Visit the grand ballroom"),
    Text("Sample flavours at Delight Bakery"),
    Text("Discuss photo package and locations"),
  ];

  List<Icon> ico = [
    const Icon(Icons.arrow_right_alt_sharp, color: Color(0xFF667C8C)),
    const Icon(Icons.arrow_right_alt_sharp, color: Color(0xFF667C8C)),
    const Icon(Icons.arrow_right_alt_sharp, color: Color(0xFF667C8C)),
  ];

  List<String> nam = ["Guests", "Vendors", "Venue", "Checklist", "Booked"];

  List page = [
    const GuestListScreen(),
    const Vendors(),
    const VenueDetailsPage(),
    const Check(),
    const Booke(),
  ];

  void _performSearch(String query) {
    setState(() {
      _searchResults = _allItems
          .where((item) => item['title'].toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void _navigateToScreen(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.userChanges(),
      builder: (context, snapshot) {
        final user = snapshot.data;
        String displayName = user?.displayName ?? "User";
        String? photoUrl = user?.photoURL;
        String firstLetter = displayName.isNotEmpty ? displayName[0].toUpperCase() : "?";

        return Scaffold(
          key: scaffoldKey,
          backgroundColor: secondaryColor,
          appBar: AppBar(
            backgroundColor: primaryColor,
            title: _isSearching
                ? TextField(
                    controller: _searchController,
                    autofocus: true,
                    decoration: const InputDecoration(
                      hintText: 'Search...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: Colors.white70),
                    ),
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                    onChanged: _performSearch,
                  )
                : const Text(
                    "Wed Plan",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
            centerTitle: false,
            actions: [
              IconButton(
                icon: Icon(_isSearching ? Icons.close : Icons.search, color: Colors.white),
                onPressed: () {
                  setState(() {
                    if (_isSearching) {
                      _isSearching = false;
                      _searchController.clear();
                      _searchResults.clear();
                    } else {
                      _isSearching = true;
                    }
                  });
                },
              ),
              InkWell(
                onTap: () {
                  scaffoldKey.currentState?.openEndDrawer();
                },
                child: CircleAvatar(
                  backgroundColor: secondaryColor.withOpacity(0.7),
                  backgroundImage: photoUrl != null ? NetworkImage(photoUrl) : null,
                  child: photoUrl == null
                      ? Text(firstLetter, style: TextStyle(color: primaryColor))
                      : null,
                ),
              ),
              const SizedBox(width: 10),
            ],
          ),
          endDrawer: const Profile(),
          body: _isSearching
              ? ListView.builder(
                  itemCount: _searchResults.length,
                  itemBuilder: (context, index) {
                    final result = _searchResults[index];
                    return ListTile(
                      title: Text(
                        result['title'],
                        style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
                      ),
                      trailing: Icon(Icons.arrow_forward_ios, color: primaryColor, size: 18),
                      onTap: () => _navigateToScreen(context, result['screen']),
                    );
                  },
                )
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Card(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          clipBehavior: Clip.antiAlias,
                          elevation: 4,
                          child: Column(
                            children: [
                              Image.network(
                                "https://cdn.pixabay.com/photo/2019/11/10/11/13/happy-valentines-day-4615557_1280.jpg",
                                height: 200,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Odescalchi Castle",
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: primaryColor,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Icon(Icons.location_on, color: primaryColor, size: 16),
                                        const SizedBox(width: 4),
                                        Expanded(
                                          child: Text(
                                            "Bracciano, Lazio, Italy.",
                                            style: TextStyle(color: primaryColor),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => const VenueDetailsPage()),
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: primaryColor,
                                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                      ),
                                      child: const Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text("View Venue Details", style: TextStyle(color: Colors.white)),
                                          Icon(Icons.chevron_right, color: Colors.white),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Quick Access",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 120,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: nam.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 12.0),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(builder: (context) => page[index]),
                                            );
                                          },
                                          child: CircleAvatar(
                                            radius: 28,
                                            backgroundColor: primaryColor,
                                            child: ic[index],
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          nam[index],
                                          style: TextStyle(fontWeight: FontWeight.w500, color: primaryColor),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Today's Agenda",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 8),
                            ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: 3,
                              itemBuilder: (context, index) {
                                return Card(
                                  elevation: 2,
                                  margin: const EdgeInsets.symmetric(vertical: 6),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  child: Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Row(
                                      children: [
                                        Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            lead[index],
                                            const SizedBox(height: 8),
                                            time[index],
                                          ],
                                        ),
                                        const SizedBox(width: 16),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              titl[index],
                                              const SizedBox(height: 4),
                                              subtit[index],
                                            ],
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(builder: (context) => const NotesScreen()),
                                            );
                                          },
                                          child: ico[index],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
