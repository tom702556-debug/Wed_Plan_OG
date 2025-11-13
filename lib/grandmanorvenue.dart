import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:wed_plan_1/venuedescription.dart';


class VenueDetailsPage extends StatelessWidget {
  const VenueDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color(0xFF667C8C);
    final Color backgroundColor = Colors.white;

    // final List<Map<String, dynamic>> venues = [
    //   {
    //     "name": "Odescalchi Castle",
    //     "location": "Rome, Italy",
    //     "image":
    //         "https://www.shutterstock.com/image-photo/stunning-aerial-scenic-view-castle-600nw-2277776349.jpg",
    //     "imggindoor": [
    //       "https://www.theknot.com/tk-media/images/0d4206e2-124d-11e4-843f-22000aa61a3e~rs_1458.h?quality=60",
    //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSGSazr3sYmLLQjLTIbMfD6AXARsn_MafsvA&s",
    //       "https://www.wantedinrome.com/i/preview/storage/uploads/2018/02/castello-di-bracciano-sala-delle-scienze.jpg",
    //       "https://media-cdn.tripadvisor.com/media/attractions-splice-spp-720x480/0a/7e/08/3d.jpg"
    //     ],
    //     "description":
    //         "Odescalchi Castle is a majestic 15th-century fortress overlooking Lake Bracciano, Italy. Known for its Renaissance elegance, grand halls, and rich history, it has hosted royal weddings and film shoots. Today, it serves as a luxurious wedding and event venue offering breathtaking views and timeless architecture.",
    //     "budget": 80000 
    //   },
    //   {
    //     "name": "Chateau de Villette",
    //     "location": "Paris, France",
    //     "image":
    //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRg4Y9mB_tNt2GCkxyaKQ1NX8kBpbGJ4jEWuA&s",
    //     "imggindoor": [
    //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ2XtpGxmgOZ8E_hhCSRx7fkv8qvRohJM1BcA&s",
    //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSr0kPHDiuWBVJvZr4jnZ1TZWeDqUUfqLKLuw&s",
    //       "https://static.wixstatic.com/media/faecd1_569ad8569eb3473db4ffb6f4dc5ab584~mv2.jpg/v1/fill/w_280,h_184,al_c,q_80,usm_0.66_1.00_0.01,enc_avif,quality_auto/DJI_0537_edited_edited_edited_edited.jpg",
    //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTTlevtDnPzg_6fNhThHaH4EHfVJ1tfOxhLWA&s"
    //     ],
    //     "description":
    //         "Chateau de Villette, often called the 'Little Versailles,' is a 17th-century masterpiece located just outside Paris. Surrounded by lush gardens designed by André Le Nôtre, it features opulent interiors, marble fireplaces, and grand staircases. A perfect venue for luxury weddings, events, and film productions.",
    //     "budget": 75000
    //   },
    //   {
    //     "name": "The Ritz Paris",
    //     "location": "Paris, France",
    //     "image":
    //         "https://media.meer.com/attachments/ac443dfd78f8e42fb6dadc0493045de066ceb8fe/store/fill/1020/574/1f351545820c464a11c2dbd4fd455c5f45e8fcba50d462d88e5ba7ca9688/The-Ritz-Paris-facade.jpg",
    //     "imggindoor": [
    //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRUW9sPn8htIVW8aAVAoAgDsoHZ-iKU-7hxiQ&s",
    //       "https://media.ritzparis.com/medias/domain12964/media100003/987-7wn7ln5qkx-web4k.jpg?twic=v1/cover=960x620/quality=85",
    //       "https://static01.nyt.com/images/2016/06/05/travel/06UPDATE2/06UPDATE2-superJumbo.jpg",
    //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRAJm2abj_ny3Xfc6OiIiMByHp67LABB-uJgg&s",
    //     ],
    //     "description":
    //         "The Ritz Paris is one of the most iconic luxury hotels in the world, located in the heart of Place Vendôme. Famous for its lavish décor, Michelin-starred dining, and legendary guests, it’s a top venue for elegant weddings, grand celebrations, and sophisticated stays.",
    //     "budget": 90000
    //   },
    //   {
    //     "name": "Ashford Castle",
    //     "location": "Cong, Ireland",
    //     "image": "https://mshanken.imgix.net/cao/16_9/glg-0915-8-1600.jpg",
    //     "imggindoor": [
    //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTk3_8LP2dXg1zrJifhjaFV-J-CXzt248A_GA&s",
    //       "https://dynamic-media-cdn.tripadvisor.com/media/photo-o/29/db/da/c0/ashford-castle.jpg?w=900&h=500&s=1",
    //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5bhLyLWDiCF5FtnBN8e8arFGuhKHDaXZWEA&s",
    //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSVE1xhMqZ70PRR9DFWZKm4CUGmb3Kud8dAXQ&s",
    //     ],
    //     "description":
    //         "Ashford Castle is a 13th-century luxury hotel set on a sprawling 350-acre estate in Ireland. With its medieval charm, royal interiors, and stunning lake views, it’s a dream location for fairytale weddings and private retreats.",
    //     "budget": 98000
    //   },
    //   {
    //     "name": "Palace of Versailles",
    //     "location": "Versailles, France",
    //     "image":
    //         "https://t3.ftcdn.net/jpg/05/01/41/34/360_F_501413461_QqH1Hbcqym5f70IVV9PKBF3cZUiuOkHD.jpg",
    //     "imggindoor": [
    //       "https://t3.ftcdn.net/jpg/06/35/11/52/360_F_635115294_oPRGjvkeAQdGO2A2T8WgNmtwmsrClUTF.jpg",
    //       "https://thumbs.dreamstime.com/b/paris-france-versailles-palace-interior-room-68089107.jpg",
    //       "https://thumbs.dreamstime.com/b/extravagant-interior-inspired-palace-versailles-image-380224820.jpg",
    //       "https://t4.ftcdn.net/jpg/05/38/92/11/360_F_538921145_KNrTDTEMFbRycYI6QD6fcDCcKB6ikkLJ.jpg",
    //     ],
    //     "description":
    //         "The Palace of Versailles is a symbol of French grandeur, with opulent halls, chandeliers, and the famous Hall of Mirrors. This UNESCO World Heritage Site offers an extraordinary setting for royal-style weddings and luxury events.",
    //     "budget": 100000
    //   },
    //   {
    //     "name": "Aman Venice",
    //     "location": "Venice, Italy",
    //     "image":
    //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTzjh_dhpN3tf9PWwNByOq7anWG4TFh6pW60w&s",
    //     "imggindoor": [
    //       "https://dynamic-media-cdn.tripadvisor.com/media/photo-o/29/78/aa/da/aman-venice.jpg?w=900&h=500&s=1",
    //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQRKGjip60jDxPaYL4WuD9fklxsmDj3PeF-eQ&s",
    //       "https://dynamic-media-cdn.tripadvisor.com/media/photo-o/29/78/aa/ba/aman-venice.jpg?w=700&h=-1&s=1",
    //       "https://cdn.sanity.io/images/c9kbt96b/production/ea091dc054c41bece18f3eb1f25e552fd56ad462-1500x849.jpg?w=2048&q=75&fit=clip&auto=format",
    //     ],
    //     "description":
    //         "Aman Venice is an exclusive luxury hotel set within a 16th-century palazzo on the Grand Canal. Featuring frescoed ceilings, opulent chandeliers, and serene gardens, it’s a haven for romantic weddings and elite events in Italy.",
    //     "budget": 89000
    //   },
    //   {
    //     "name": "W Koh Samui",
    //     "location": "Ko Samui, Thailand",
    //     "image":
    //         "https://res.klook.com/image/upload/w_750,h_469,c_fill,q_85/w_80,x_15,y_15,g_south_west,l_Klook_water_br_trans_yhcmh3/activities/lhnndxcwke9h5cgagfjo.jpg",
    //     "imggindoor": [
    //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQCJM-taQZj84o2kNLhRbBgiwmQGN4U4eaSWg&s",
    //       "https://q-xx.bstatic.com/xdata/images/hotel/max500/19291794.jpg?k=b7717e2996c0d63e3c7f909ab9e5e8e9321ec48b1fa4cacff643b2c7ecc30e3c&o=",
    //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQwDyaVyteFxHvz6ohat8WPP4O7jHUT19ayjA&s",
    //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxA_ZmIHkEgqeyFuwUykcuTIHyT5G-CDsr9A&s",
    //     ],
    //     "description":
    //         "W Koh Samui is a chic 5-star resort offering beachfront luxury with contemporary Thai design. Perfect for destination weddings and tropical getaways, it combines ocean views, private villas, and exceptional hospitality.",
    //     "budget": 76000
    //   },
    // ];

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text(
          "Venues & Hotels",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: StreamBuilder<QuerySnapshot>(
         stream: FirebaseFirestore.instance.collection('venue').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No venues available.",
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          final venues = snapshot.data!.docs;

          return ListView.builder(
            itemCount: venues.length,
            itemBuilder: (context, index) {
              // final venue = venues[index];
                 final venue = venues[index].data() as Map<String, dynamic>;
              final image = venue['image'] ?? '';
              final name = venue['name'] ?? '';
              final location = venue['location'] ?? '';
              final budget = venue['budget']?.toString() ?? '';
              final description = venue['description'] ?? '';
              return Card(
                margin: const EdgeInsets.all(12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                      child: Image.network(
                        venue['image'],
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            venue['name'],
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.location_on, size: 18, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                venue['location'],
                                style: const TextStyle(fontSize: 15, color: Colors.grey),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 16, bottom: 12, top: 4),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => VenueDes(b: venue)),
                            );
                          },
                          child: const Text(
                            "View",
                            style: TextStyle(color: Colors.white, fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }
      ),
    );
  }
}





























// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:wed_plan_1/venuedescription.dart';

// class VenueDetailsPage extends StatelessWidget {
//   const VenueDetailsPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final Color primaryColor = const Color(0xFF667C8C);
//     final Color backgroundColor = Colors.white;

//     return Scaffold(
//       backgroundColor: backgroundColor,
//       appBar: AppBar(
//         backgroundColor: primaryColor,
//         title: const Text(
//           "Venues & Hotels",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         iconTheme: const IconThemeData(color: Colors.white),
//       ),
//       body: StreamBuilder<QuerySnapshot>(
//         stream: FirebaseFirestore.instance.collection('venue').snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//             return const Center(child: Text("No venues available"));
//           }

//           final venues = snapshot.data!.docs;

//           return ListView.builder(
//             itemCount: venues.length,
//             itemBuilder: (context, index) {
//               final venue = venues[index].data()! as Map<String, dynamic>;
//               final List<dynamic> indoorImages = venue['imggindoor'] ?? [];

//               return Card(
//                 margin: const EdgeInsets.all(12),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 elevation: 4,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Main Image
//                     ClipRRect(
//                       borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
//                       child: Image.network(
//                         venue['image'] ?? '',
//                         height: 200,
//                         width: double.infinity,
//                         fit: BoxFit.cover,
//                         errorBuilder: (_, __, ___) =>
//                             Container(height: 200, color: Colors.grey),
//                       ),
//                     ),

//                     // Venue Name & Location
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             venue['name'] ?? 'No name',
//                             style: TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                               color: primaryColor,
//                             ),
//                           ),
//                           const SizedBox(height: 6),
//                           Row(
//                             children: [
//                               const Icon(Icons.location_on, size: 18, color: Colors.grey),
//                               const SizedBox(width: 4),
//                               Text(
//                                 venue['location'] ?? 'No location',
//                                 style: const TextStyle(fontSize: 15, color: Colors.grey),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),

//                     // Indoor Images Carousel
//                     if (indoorImages.isNotEmpty)
//                       SizedBox(
//                         height: 120,
//                         child: ListView.builder(
//                           scrollDirection: Axis.horizontal,
//                           itemCount: indoorImages.length,
//                           itemBuilder: (context, imgIndex) {
//                             return Container(
//                               margin: const EdgeInsets.symmetric(horizontal: 8),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(8),
//                                 child: Image.network(
//                                   indoorImages[imgIndex] ?? '',
//                                   width: 160,
//                                   height: 120,
//                                   fit: BoxFit.cover,
//                                   errorBuilder: (_, __, ___) =>
//                                       Container(width: 160, height: 120, color: Colors.grey),
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),

//                     const SizedBox(height: 10),

//                     // View Button
//                     Align(
//                       alignment: Alignment.centerRight,
//                       child: Padding(
//                         padding: const EdgeInsets.only(right: 16, bottom: 12),
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: primaryColor,
//                             padding:
//                                 const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                           ),
//                           onPressed: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => VenueDes(b: venue),
//                               ),
//                             );
//                           },
//                           child: const Text(
//                             "View",
//                             style: TextStyle(color: Colors.white, fontSize: 15),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }





