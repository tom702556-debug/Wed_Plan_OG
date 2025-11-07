import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:url_launcher/url_launcher.dart';

class Vendordet extends StatelessWidget {
  final String name;
  final String description;
  final double rating;

  const Vendordet({
    super.key,
    required this.name,
    required this.description,
    required this.rating,
  });

  List<String> _getVendorImages() {
    final vendor = name.trim().toLowerCase();

    if (vendor.contains('floral') ||
        vendor.contains('decor') ||
        vendor.contains('flower')) {
      return [
        'https://static.vecteezy.com/system/resources/thumbnails/070/279/108/small/a-grand-floral-arrangement-in-a-rich-burgundy-setting-with-ornate-gold-columns-and-scattered-rose-petals-photo.jpg',
        'https://images.unsplash.com/photo-1591604466107-ec97de577aff',
        'https://i.ytimg.com/vi/YS6zuv6ZzCU/hq720.jpg',
        'https://t3.ftcdn.net/jpg/06/54/85/48/360_F_654854830_E54alopA8dkwTph7f7lCQJpcjsaMiWFr.jpg',
      ];
    } else if (vendor.contains('planner') ||
        vendor.contains('management') ||
        vendor.contains('organizer')) {
      return [
        'https://images.unsplash.com/photo-1529634892930-4bea6abe5548',
        'https://images.unsplash.com/photo-1579532536935-619928decd5d',
        'https://images.unsplash.com/photo-1542038784456-1ea8e935640e',
        'https://images.unsplash.com/photo-1529634972446-14c92d1d50b6',
      ];
    } else if (vendor.contains('cater') ||
        vendor.contains('food') ||
        vendor.contains('dining')) {
      return [
        'https://images.unsplash.com/photo-1555243896-c709bfa0b564',
        'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
        'https://weddingsutra.com/images/wedding-images/blog-images/catering-services/catering-services-img1.jpg',
      ];
    } else if (vendor.contains('photo') ||
        vendor.contains('video') ||
        vendor.contains('shoot')) {
      return [
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_VbHK6Kd9tKJhHWl3QvpmfBXXaG4Vu3OoWg&s',
        'https://images.unsplash.com/photo-1494790108377-be9c29b29330',
        'https://images.squarespace-cdn.com/content/v1/5531434ee4b003aefe38e6a6/1487180625387-P46TTKZYZFK9CG6DNIAK/image-asset.jpeg',
        'https://t3.ftcdn.net/jpg/04/72/21/72/360_F_472217215_wKbTd8wwwu8vxixhCGiXKKhUEQ9qbdbn.jpg',
      ];
    } else if (vendor.contains('dj')) {
      return [
        'https://t4.ftcdn.net/jpg/09/53/76/89/360_F_953768903_0y37PzaQb8a09C38qWB8WWGwSgiSVgF0.jpg',
        'https://images.unsplash.com/photo-1507874457470-272b3c8d8ee2',
        'https://images.unsplash.com/photo-1518972559570-7cc1309f3229',
        'https://akm-img-a-in.tosshub.com/lingo/brt/images/story/202404/662f71d9be800-10-wedding-djs-to-book-for-your-wedding-290928589-16x9.png',
      ];
    } else if (vendor.contains('grand') ||
        vendor.contains('estate') ||
        vendor.contains('venue')) {
      return [
        'https://images.unsplash.com/photo-1600585154340-be6161a56a0c',
        'https://images.unsplash.com/photo-1599423300746-b62533397364',
        'https://images.unsplash.com/photo-1580587771525-78b9dba3b914',
        'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c',
      ];
    } else {
      return [
        'https://images.unsplash.com/photo-1506744038136-46273834b3fb',
        'https://images.unsplash.com/photo-1523580846011-d3a5bc25702b',
        'https://images.unsplash.com/photo-1604328698692-f76ea9498e76',
        'https://images.unsplash.com/photo-1591604466107-ec97de577aff',
      ];
    }
  }

  String _getBudget() {
    final vendor = name.trim().toLowerCase();
    if (vendor.contains('floral')) return '₹1,50,000 - ₹3,00,000';
    if (vendor.contains('planner')) return '₹3,00,000 - ₹7,00,000';
    if (vendor.contains('cater')) return '₹1,200 - ₹2,500 per plate';
    if (vendor.contains('photo')) return '₹1,00,000 - ₹2,50,000';
    if (vendor.contains('dj')) return '₹80,000 - ₹1,50,000';
    if (vendor.contains('grand') || vendor.contains('estate'))
      return '₹5,00,000 - ₹15,00,000';
    return '₹50,000 - ₹1,00,000';
  }

  List<Map<String, String>> _getReviews() {
    return [
      {
        'name': 'Anjali Sharma',
        'review': 'Absolutely stunning setup! Very professional and elegant.',
      },
      {
        'name': 'Rahul Mehta',
        'review': 'Exceeded expectations. The detailing was world-class.',
      },
      {
        'name': 'Simran Kaur',
        'review': 'Made our wedding day magical. Highly recommended!',
      },
    ];
  }

  Future<void> _makePhoneCall(BuildContext context, String phoneNumber) async {
    final Uri uri = Uri.parse('tel:$phoneNumber');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open dialer')),
      );
    }
  }

  Future<void> _sendEmail(BuildContext context, String emailAddress) async {
    final Uri uri = Uri(
      scheme: 'mailto',
      path: emailAddress,
      query: Uri(queryParameters: {
        'subject': 'Inquiry about your services',
        'body': 'Hello,\n\nI would like to know more about your services.\n\nThank you.'
      }).query,
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open email app')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color(0xFF667C8C);
    final List<String> images = _getVendorImages();
    final String budget = _getBudget();
    final List<Map<String, String>> reviews = _getReviews();

    final String phone = '+919876543210';
    final String email = 'info@${name.replaceAll(' ', '').toLowerCase()}.com';

    return Scaffold(
      appBar: AppBar(
        title: Text(name, style: const TextStyle(color: Colors.white)),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CarouselSlider(
                items: images
                    .map(
                      (url) => ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          url,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    )
                    .toList(),
                options: CarouselOptions(
                  height: 230,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 0.9,
                  aspectRatio: 16 / 9,
                ),
              ),
              const SizedBox(height: 20),
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 22),
                          const SizedBox(width: 6),
                          Text(
                            rating.toString(),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        name,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Budget: $budget',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Client Reviews',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 10),
              ...reviews.map(
                (review) => Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.grey,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    title: Text(
                      review['name']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(review['review']!),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _makePhoneCall(context, phone),
                    icon: const Icon(Icons.call, color: Colors.white),
                    label: const Text('Call Now', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _sendEmail(context, email),
                    icon: const Icon(Icons.email, color: Colors.white),
                    label: const Text('Email Vendor', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
