import 'package:flutter/material.dart';

const Color _primaryColor = Color(0xFF667C8C);

class Guest {
  String name;
  String relationship;
  String status;
  String phone;
  String email;

  Guest({
    required this.name,
    required this.relationship,
    required this.status,
    required this.phone,
    required this.email,
  });
}

class GuestListScreen extends StatefulWidget {
  const GuestListScreen({Key? key}) : super(key: key);

  @override
  State<GuestListScreen> createState() => _GuestListScreenState();
}

class _GuestListScreenState extends State<GuestListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final Map<String, List<Guest>> categorizedGuests = {
    "Bride's Side": [
      Guest(name: 'Niftty', relationship: "Bride's Sister", status: 'Confirmed', phone: '9876543210', email: 'niftty@mail.com'),
      Guest(name: 'Steve', relationship: "Bride's Cousin", status: 'Declined', phone: '9876543222', email: 'steve@mail.com'),
      Guest(name: 'Sela', relationship: "Bride's Friend", status: 'Pending', phone: '9876543333', email: 'sela@mail.com'),
      Guest(name: 'Kappal', relationship: "Bride's Friend", status: 'Confirmed', phone: '9876543444', email: 'kappal@mail.com'),
    ],
    "Groom's Side": [
      Guest(name: 'Settu', relationship: "Groom's Best Man", status: 'Pending', phone: '9876543555', email: 'settu@mail.com'),
      Guest(name: 'Pandiyammal', relationship: "Groom's Aunt", status: 'Confirmed', phone: '9876543666', email: 'pandi@mail.com'),
      Guest(name: 'Ramendran', relationship: "Groom's Colleague", status: 'Confirmed', phone: '9876543777', email: 'ram@mail.com'),
      Guest(name: 'Pandidhurey', relationship: "Groom's Uncle", status: 'Pending', phone: '9876543888', email: 'pandid@mail.com'),
    ],
  };

  Map<String, List<Guest>> _filterGuests() {
    if (_searchQuery.isEmpty) return categorizedGuests;
    return {
      for (var entry in categorizedGuests.entries)
        entry.key: entry.value
            .where((guest) => guest.name.toLowerCase().contains(_searchQuery.toLowerCase()))
            .toList(),
    };
  }

  void _showGuestOptionsBottomSheet(String category, Guest guest) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Wrap(
            runSpacing: 10,
            children: [
              Center(
                child: Text(
                  guest.name,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _primaryColor),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.check_circle, color: Colors.green),
                title: const Text("Mark as Confirmed"),
                onTap: () {
                  setState(() => guest.status = 'Confirmed');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.hourglass_empty, color: Colors.orange),
                title: const Text("Mark as Pending"),
                onTap: () {
                  setState(() => guest.status = 'Pending');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.cancel, color: Colors.red),
                title: const Text("Mark as Declined"),
                onTap: () {
                  setState(() => guest.status = 'Declined');
                  Navigator.pop(context);
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.grey),
                title: const Text("Remove Guest"),
                onTap: () {
                  setState(() => categorizedGuests[category]!.remove(guest));
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAddGuestBottomSheet() {
    final TextEditingController nameCtrl = TextEditingController();
    final TextEditingController relCtrl = TextEditingController();
    final TextEditingController phoneCtrl = TextEditingController();
    final TextEditingController emailCtrl = TextEditingController();
    String status = 'Pending';
    String selectedSide = "Bride's Side";

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Text("Add New Guest", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _primaryColor)),
                const SizedBox(height: 15),
                DropdownButtonFormField<String>(
                  value: selectedSide,
                  items: categorizedGuests.keys
                      .map((side) => DropdownMenuItem(value: side, child: Text(side)))
                      .toList(),
                  onChanged: (val) => selectedSide = val!,
                  decoration: const InputDecoration(labelText: 'Select Side'),
                ),
                TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Full Name')),
                TextField(controller: relCtrl, decoration: const InputDecoration(labelText: 'Relationship')),
                TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Phone Number')),
                TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Email')),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: status,
                  items: ['Confirmed', 'Pending', 'Declined']
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (val) => status = val!,
                  decoration: const InputDecoration(labelText: 'Status'),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      categorizedGuests[selectedSide]!.add(
                        Guest(
                          name: nameCtrl.text,
                          relationship: relCtrl.text,
                          status: status,
                          phone: phoneCtrl.text,
                          email: emailCtrl.text,
                        ),
                      );
                    });
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 20),
                    child: Text("Add Guest", style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRsvpOverview() {
    int confirmed = 0, pending = 0, declined = 0;
    for (var guests in categorizedGuests.values) {
      for (var g in guests) {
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
        Text('$count', style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: const TextStyle(color: Colors.black54)),
      ],
    );
  }

  int _getTotalGuests() {
    int total = 0;
    for (var guests in categorizedGuests.values) {
      total += guests.length;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final filteredGuests = _filterGuests();
    final totalGuests = _getTotalGuests();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Guest List', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_rounded, color: _primaryColor, size: 30),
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
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
            onChanged: (val) => setState(() => _searchQuery = val),
          ),
          const SizedBox(height: 20),
          ...filteredGuests.entries.expand((entry) {
            return [
              Text(
                "${entry.key} (${entry.value.length})",
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: _primaryColor),
              ),
              const SizedBox(height: 10),
              ...entry.value.map((guest) => Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      title: Text(guest.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${guest.relationship} • ${guest.status}', style: const TextStyle(color: Colors.black54)),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 18, color: _primaryColor),
                      onTap: () => _showGuestOptionsBottomSheet(entry.key, guest),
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
