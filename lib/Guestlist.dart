import 'dart:async';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

const Color _primaryColor = Color(0xFF667C8C);

class Guest {
  final String? docId;
  final String name;
  final String relationship;
  String status;
  final String phone;
  final String email;

  Guest({
    this.docId,
    required this.name,
    required this.relationship,
    required this.status,
    required this.phone,
    required this.email,
  });

  factory Guest.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Guest(
      docId: doc.id,
      name: data['name'] ?? '',
      relationship: data['relationship'] ?? '',
      status: data['status'] ?? 'Pending',
      phone: data['phone'] ?? '',
      email: data['email'] ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'relationship': relationship,
      'status': status,
      'phone': phone,
      'email': email,
    };
  }
}

class GuestListScreen extends StatefulWidget {
  const GuestListScreen({Key? key}) : super(key: key);
  @override
  State<GuestListScreen> createState() => _GuestListScreenState();
}

class _GuestListScreenState extends State<GuestListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _isAdding = false;

  final CollectionReference _guestsCol =
      FirebaseFirestore.instance.collection('guests');

  final Map<String, List<Guest>> _categorizedGuests = {
    "Bride's Side": [],
    "Groom's Side": [],
  };

  late StreamSubscription<QuerySnapshot> _subscription;

  @override
  void initState() {
    super.initState();
    _listenToGuests();
  }

  @override
  void dispose() {
    _subscription.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _listenToGuests() {
    _subscription = _guestsCol.snapshots().listen(
      (snapshot) {
        // Clear all local data
        for (var list in _categorizedGuests.values) {
          list.clear();
        }

        // Rebuild from Firestore
        for (var doc in snapshot.docs) {
          final guest = Guest.fromFirestore(doc);
          final side = doc['side'] as String? ?? "Bride's Side";

          if (!_categorizedGuests.containsKey(side)) {
            _categorizedGuests[side] = [];
          }
          _categorizedGuests[side]!.add(guest);
        }

        if (mounted) setState(() {});
      },
      onError: (error) {
        print('Firestore listen error: $error');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Sync failed: $error')),
          );
        }
      },
    );
  }

  Map<String, List<Guest>> _filterGuests() {
    if (_searchQuery.isEmpty) return _categorizedGuests;

    final Map<String, List<Guest>> filtered = {};
    for (var entry in _categorizedGuests.entries) {
      final matches = entry.value
          .where((g) => g.name.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
      if (matches.isNotEmpty) filtered[entry.key] = matches;
    }
    return filtered;
  }

  // FIXED: Only write to Firestore — listener handles UI
  Future<void> _addGuest({
    required String side,
    required String name,
    required String relationship,
    required String phone,
    required String email,
    required String status,
  }) async {
    if (name.trim().isEmpty) return;

    try {
      await _guestsCol.add({
        'name': name.trim(),
        'relationship': relationship.trim(),
        'status': status,
        'phone': phone.trim(),
        'email': email.trim(),
        'side': side,
      });
      print('Guest added to Firestore');
    } catch (e) {
      print('Add error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to add: $e')),
        );
      }
    }
  }

  Future<void> _updateStatus(Guest guest, String newStatus) async {
    if (guest.docId == null) return;

    try {
      await _guestsCol.doc(guest.docId).update({'status': newStatus});
      print('Status updated: ${guest.name} → $newStatus');
    } catch (e) {
      print('Update error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Update failed: $e')),
        );
      }
    }
  }

  Future<void> _deleteGuest(String side, Guest guest) async {
    if (guest.docId == null) return;

    try {
      await _guestsCol.doc(guest.docId).delete();
      print('Guest deleted: ${guest.name}');
    } catch (e) {
      print('Delete error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Delete failed: $e')),
        );
      }
    }
  }

  void _showGuestOptionsBottomSheet(String side, Guest guest) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Wrap(
          runSpacing: 10,
          children: [
            Center(
              child: Text(
                guest.name,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: _primaryColor),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.check_circle, color: Colors.green),
              title: const Text("Mark as Confirmed"),
              onTap: () async {
                await _updateStatus(guest, 'Confirmed');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.hourglass_empty, color: Colors.orange),
              title: const Text("Mark as Pending"),
              onTap: () async {
                await _updateStatus(guest, 'Pending');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.cancel, color: Colors.red),
              title: const Text("Mark as Declined"),
              onTap: () async {
                await _updateStatus(guest, 'Declined');
                Navigator.pop(context);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.grey),
              title: const Text("Remove Guest"),
              onTap: () async {
                await _deleteGuest(side, guest);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAddGuestBottomSheet() {
    final nameCtrl = TextEditingController();
    final relCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final emailCtrl = TextEditingController();

    String status = 'Pending';
    String selectedSide = "Bride's Side";

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 16,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Add New Guest",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: _primaryColor),
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: selectedSide,
                items: _categorizedGuests.keys
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => selectedSide = v!,
                decoration: const InputDecoration(labelText: 'Select Side'),
              ),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Full Name'),
              ),
              TextField(
                controller: relCtrl,
                decoration: const InputDecoration(labelText: 'Relationship'),
              ),
              TextField(
                controller: phoneCtrl,
                decoration: const InputDecoration(labelText: 'Phone Number'),
              ),
              TextField(
                controller: emailCtrl,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: status,
                items: ['Confirmed', 'Pending', 'Declined']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => status = v!,
                decoration: const InputDecoration(labelText: 'Status'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _isAdding
                    ? null
                    : () async {
                        if (nameCtrl.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Name is required')),
                          );
                          return;
                        }
                        setState(() => _isAdding = true);
                        await _addGuest(
                          side: selectedSide,
                          name: nameCtrl.text,
                          relationship: relCtrl.text,
                          phone: phoneCtrl.text,
                          email: emailCtrl.text,
                          status: status,
                        );
                        if (mounted) setState(() => _isAdding = false);
                        Navigator.pop(context);
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: _isAdding
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2),
                      )
                    : const Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: 12, horizontal: 20),
                        child: Text(
                          "Add Guest",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRsvpOverview() {
    int confirmed = 0, pending = 0, declined = 0;
    for (var list in _categorizedGuests.values) {
      for (var g in list) {
        if (g.status == 'Confirmed') confirmed++;
        else if (g.status == 'Pending') pending++;
        else declined++;
      }
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _rsvpCountCard('Confirmed', confirmed, Colors.green),
        _rsvpCountCard('Pending', pending, Colors.orange),
        _rsvpCountCard('Declined', declined, Colors.red),
      ],
    );
  }

  Widget _rsvpCountCard(String label, int count, Color color) {
    return Column(
      children: [
        Text('$count',
            style: TextStyle(
                color: color, fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: const TextStyle(color: Colors.black54)),
      ],
    );
  }

  int _getTotalGuests() {
    return _categorizedGuests.values.fold(0, (sum, list) => sum + list.length);
  }

  @override
  Widget build(BuildContext context) {
    final filteredGuests = _filterGuests();
    final totalGuests = _getTotalGuests();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Guest List',
            style:
                TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_rounded,
                color: _primaryColor, size: 30),
            onPressed: _showAddGuestBottomSheet,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          Center(
            child: Text(
              "Total Guests: $totalGuests",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: _primaryColor,
              ),
            ),
          ),
          const SizedBox(height: 15),
          _buildRsvpOverview(),
          const SizedBox(height: 20),
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search, color: _primaryColor),
              hintText: "Search Guest",
              filled: true,
              fillColor: Colors.grey.shade200,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none),
            ),
            onChanged: (val) => setState(() => _searchQuery = val),
          ),
          const SizedBox(height: 20),
          ...filteredGuests.entries.expand((entry) {
            return [
              Text(
                "${entry.key} (${entry.value.length})",
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: _primaryColor),
              ),
              const SizedBox(height: 10),
              ...entry.value.map((guest) => Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      title: Text(guest.name,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${guest.relationship} • ${guest.status}',
                          style: const TextStyle(color: Colors.black54)),
                      trailing: const Icon(Icons.arrow_forward_ios,
                          size: 18, color: _primaryColor),
                      onTap: () =>
                          _showGuestOptionsBottomSheet(entry.key, guest),
                    ),
                  )),
              const SizedBox(height: 20),
            ];
          }),
        ],
      ),
    );
  }
}