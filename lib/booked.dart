// import 'package:flutter/material.dart';

// class Booke extends StatefulWidget {
//   const Booke({super.key});

//   @override
//   State<Booke> createState() => _BookeState();
// }

// class _BookeState extends State<Booke> {
//   final Color primaryColor = const Color(0xFF667C8C);

//   final List<Map<String, dynamic>> items = [
//     {
//       "title": "Venues",
//       "subtitle": "Explore and book your dream venue",
//       "icon": Icons.location_city,
//     },

//     {
//       "title": "Payments",
//       "subtitle": "Track your transactions and balances",
//       "icon": Icons.payment,
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         title: const Text(
//           "Bookings",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: primaryColor,
//         foregroundColor: Colors.white,
//         elevation: 0,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: items.length,
//         itemBuilder: (context, index) {
//           final item = items[index];
//           return Card(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(16),
//             ),
//             elevation: 3,
//             margin: const EdgeInsets.only(bottom: 12),
//             child: ListTile(
//               leading: CircleAvatar(
//                 backgroundColor: primaryColor.withOpacity(0.1),
//                 child: Icon(
//                   item["icon"],
//                   color: primaryColor,
//                 ),
//               ),
//               title: Text(
//                 item["title"],
//                 style: TextStyle(
//                   color: primaryColor,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               subtitle: Text(
//                 item["subtitle"],
//                 style: const TextStyle(color: Colors.black54),
//               ),
//               trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
//               onTap: () {},
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class Booke extends StatefulWidget {
  final Map<String, dynamic>? bookingData;

  const Booke({super.key, this.bookingData});

  @override
  State<Booke> createState() => _BookeState();
}

class _BookeState extends State<Booke> {
  final Color primaryColor = const Color(0xFF667C8C);

  final List<Map<String, dynamic>> items = [
    {
      "title": "Venues",
      "subtitle": "Explore and book your dream venue",
      "icon": Icons.location_city,
    },
    {
      "title": "Payments",
      "subtitle": "Track your transactions and balances",
      "icon": Icons.payment,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final booking = widget.bookingData;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          "Bookings",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (booking != null) ...[
            Card(
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: Icon(Icons.event, color: primaryColor),
                title: Text("Booked by: ${booking["name"]}"),
                subtitle: Text(
                  "Guests: ${booking["guests"]}\nDate: ${booking["date"]}\nPhone: ${booking["phone"]}",
                ),
              ),
            ),
          ],
          ...items.map((item) => Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: primaryColor.withOpacity(0.1),
                    child: Icon(item["icon"], color: primaryColor),
                  ),
                  title: Text(
                    item["title"],
                    style: TextStyle(
                      color: primaryColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    item["subtitle"],
                    style: const TextStyle(color: Colors.black54),
                  ),
                  trailing:
                      const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  onTap: () {},
                ),
              )),
        ],
      ),
    );
  }
}
