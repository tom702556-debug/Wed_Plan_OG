import 'package:flutter/material.dart';
import 'package:flutter_application_1/vendordetails.dart';
import 'vendordetails.dart';

class Vendor {
  final String name;
  final String category;
  final double rating;
  final int reviewCount;
  final String description;

  Vendor({
    required this.name,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.description,
  });
}

class Vendors extends StatefulWidget {
  const Vendors({super.key});

  @override
  State<Vendors> createState() => _VendorsState();
}

class _VendorsState extends State<Vendors> {
  final Color primaryColor = const Color(0xFF667C8C);
  final Color secondaryColor = Colors.white;

  final List<Vendor> vendorList = [
    Vendor(
      name: 'DreamLens Photography',
      category: 'Photographer',
      rating: 4.9,
      reviewCount: 128,
      description:
          'Capturing your special moments with an artistic touch and vibrant imagery.',
    ),
    Vendor(
      name: 'Gourmet Bites Catering',
      category: 'Caterer',
      rating: 4.8,
      reviewCount: 95,
      description:
          'Exquisite culinary experiences tailored to your taste, creating unforgettable feasts.',
    ),
    Vendor(
      name: 'Petal Perfect Florals',
      category: 'Florist',
      rating: 4.7,
      reviewCount: 88,
      description:
          'Stunning floral arrangements that transform your venue into a botanical wonderland.',
    ),
    Vendor(
      name: 'The Grand Estate',
      category: 'Venue',
      rating: 5.0,
      reviewCount: 203,
      description:
          'A breathtaking backdrop for your wedding, offering elegance and unmatched service.',
    ),
    Vendor(
      name: 'Groove Masters DJ',
      category: 'DJ/Band',
      rating: 4.6,
      reviewCount: 72,
      description:
          'Keeping the party alive with a perfect mix of tunes, ensuring everyone hits the dance floor.',
    ),
  ];

  String searchQuery = '';
  String selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final filteredVendors = vendorList.where((vendor) {
      final matchesSearch =
          vendor.name.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesCategory =
          selectedCategory == 'All' || vendor.category == selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        title: const Text(
          'Vendors',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: primaryColor,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (value) => setState(() => searchQuery = value),
              decoration: InputDecoration(
                hintText: 'Search vendors...',
                prefixIcon: Icon(Icons.search, color: primaryColor),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16.0, bottom: 16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  'All',
                  'Photographer',
                  'Caterer',
                  'Florist',
                  'Venue',
                  'DJ/Band'
                ]
                    .map(
                      (cat) => Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(cat),
                          selected: selectedCategory == cat,
                          onSelected: (selected) {
                            setState(() {
                              selectedCategory = cat;
                            });
                          },
                          selectedColor: primaryColor,
                          backgroundColor: Colors.grey[200],
                          labelStyle: TextStyle(
                            color: selectedCategory == cat
                                ? secondaryColor
                                : Colors.black87,
                            fontWeight: selectedCategory == cat
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: filteredVendors.length,
              itemBuilder: (context, index) {
                return _VendorListItem(
                  vendor: filteredVendors[index],
                  primaryColor: primaryColor,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _VendorListItem extends StatelessWidget {
  final Vendor vendor;
  final Color primaryColor;

  const _VendorListItem({required this.vendor, required this.primaryColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vendor.name,
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: primaryColor),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    vendor.category,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    '${vendor.rating} (${vendor.reviewCount})',
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.star, color: Colors.amber, size: 16),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            vendor.description,
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.call, size: 18, color: primaryColor),
                label: Text('Call',
                    style: TextStyle(
                        color: primaryColor, fontWeight: FontWeight.bold)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: primaryColor.withOpacity(0.5)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.email, size: 18, color: primaryColor),
                label: Text('Email',
                    style: TextStyle(
                        color: primaryColor, fontWeight: FontWeight.bold)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: primaryColor.withOpacity(0.5)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Vendordet(
                        name: vendor.name,
                        description: vendor.description,
                        rating: vendor.rating,
                      ),
                    ),
                  );
                },
                child: Row(
                  children: [
                    Text('View Details',
                        style: TextStyle(
                            color: primaryColor, fontWeight: FontWeight.bold)),
                    Icon(Icons.chevron_right, color: primaryColor),
                  ],
                ),
              ),
            ],
          ),
          const Divider(thickness: 1, height: 20),
        ],
      ),
    );
  }
}
