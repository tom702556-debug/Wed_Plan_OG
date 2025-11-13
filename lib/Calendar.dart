import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

const Color _primaryColor = Color(0xFF667C8C);

class TimelineEvent {
  final String id;
  final String time;
  final String title;
  final String description;
  final String location;
  final String assigned;
  final bool isCompleted;

  TimelineEvent({
    required this.id,
    required this.time,
    required this.title,
    required this.description,
    required this.location,
    required this.assigned,
    required this.isCompleted,
  });

  factory TimelineEvent.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TimelineEvent(
      id: doc.id,
      time: data['time'] ?? '',
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      location: data['location'] ?? '',
      assigned: data['assigned'] ?? '',
      isCompleted: data['isCompleted'] ?? false,
    );
  }
}

class WeddingCalendarScreen extends StatefulWidget {
  const WeddingCalendarScreen({super.key});

  @override
  State<WeddingCalendarScreen> createState() => _WeddingCalendarScreenState();
}

class _WeddingCalendarScreenState extends State<WeddingCalendarScreen> {
  final CollectionReference _timelineRef =
      FirebaseFirestore.instance.collection('timeline_events');

  @override
  void initState() {
    super.initState();
    _initTimeline();
  }

  Future<void> _initTimeline() async {
    final snapshot = await _timelineRef.get();
    if (snapshot.docs.isEmpty) {
      final defaultEvents = [
        _event("08:00 AM", "Bride & Groom Prep", "Hair & makeup for bride, groom getting ready", "Bride Suite / Groom Suite", "Makeup Artist & Barber"),
        _event("10:00 AM", "First Look", "Private moment between couple", "Garden", "Photographer"),
        _event("10:30 AM", "Bridal Party Photos", "Group shots with bridesmaids & groomsmen", "Garden", "Photographer"),
        _event("11:00 AM", "Family Formals", "Immediate family portraits", "Garden", "Photographer"),
        _event("12:00 PM", "Guests Arrive", "Welcome guests & seating", "Venue Entrance", "Ushers"),
        _event("12:30 PM", "Ceremony Starts", "Processional → Vows → Ring exchange → Kiss", "Ceremony Lawn", "Officiant & Musicians"),
        _event("01:00 PM", "Ceremony Ends", "Recessional & confetti/bubbles", "Ceremony Lawn", "Coordinator"),
        _event("01:15 PM", "Cocktail Hour", "Drinks & hors d'oeuvres", "Cocktail Garden", "Catering Team"),
        _event("02:15 PM", "Grand Entrance", "Wedding party introduced", "Reception Hall", "DJ / Band"),
        _event("02:30 PM", "First Dance", "Bride & Groom", "Dance Floor", "DJ / Band"),
        _event("02:40 PM", "Welcome Speech", "Parents or couple", "Head Table", "Host"),
        _event("02:45 PM", "Dinner Served", "Plated / buffet", "Reception Hall", "Catering Team"),
        _event("04:00 PM", "Speeches & Toasts", "Best Man, Maid of Honor, etc.", "Head Table", "Speakers"),
        _event("04:30 PM", "Cake Cutting", "Official cake moment", "Cake Table", "Photographer"),
        _event("04:45 PM", "Parent Dances", "Father-Daughter & Mother-Son", "Dance Floor", "DJ / Band"),
        _event("05:00 PM", "Open Dance Floor", "Party time!", "Dance Floor", "DJ / Band"),
        _event("07:00 PM", "Bouquet & Garter Toss", "Fun tradition", "Dance Floor", "DJ / MC"),
        _event("08:00 PM", "Golden Hour Photos", "Sunset portraits", "Venue Grounds", "Photographer"),
        _event("09:30 PM", "Sparkler Exit", "Grand send-off", "Venue Entrance", "Coordinator & Guests"),
        _event("10:00 PM", "After-Party", "Optional late-night snacks & dancing", "Lounge", "Bar Staff"),
      ];
      final batch = FirebaseFirestore.instance.batch();
      for (var e in defaultEvents) {
        final docRef = _timelineRef.doc();
        batch.set(docRef, e);
      }
      await batch.commit();
    }
  }

  Map<String, dynamic> _event(String time, String title, String desc, String location, String assigned) {
    return {
      'time': time,
      'title': title,
      'description': desc,
      'location': location,
      'assigned': assigned,
      'isCompleted': false,
    };
  }

  void _showEventDialog({TimelineEvent? event}) {
    final isEdit = event != null;
    final timeController = TextEditingController(text: isEdit ? event.time : '');
    final titleController = TextEditingController(text: isEdit ? event.title : '');
    final descController = TextEditingController(text: isEdit ? event.description : '');
    final locationController = TextEditingController(text: isEdit ? event.location : '');
    final assignedController = TextEditingController(text: isEdit ? event.assigned : '');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isEdit ? "Edit Timeline Event" : "Add New Timeline Event"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: timeController, decoration: const InputDecoration(labelText: "Time")),
                TextField(controller: titleController, decoration: const InputDecoration(labelText: "Title")),
                TextField(controller: descController, decoration: const InputDecoration(labelText: "Description"), maxLines: 2),
                TextField(controller: locationController, decoration: const InputDecoration(labelText: "Location")),
                TextField(controller: assignedController, decoration: const InputDecoration(labelText: "Assigned To")),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
              onPressed: () async {
                final data = {
                  'time': timeController.text.trim(),
                  'title': titleController.text.trim(),
                  'description': descController.text.trim(),
                  'location': locationController.text.trim(),
                  'assigned': assignedController.text.trim(),
                  'isCompleted': isEdit ? event!.isCompleted : false,
                };
                if (isEdit) {
                  await _timelineRef.doc(event!.id).update(data);
                } else {
                  await _timelineRef.add(data);
                }
                Navigator.pop(context);
              },
              child: Text(isEdit ? "Update" : "Add", style: const TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  Future<void> _toggleCompletion(String id, bool current) async {
    await _timelineRef.doc(id).update({'isCompleted': !current});
  }

  Future<void> _deleteEvent(String id) async {
    await _timelineRef.doc(id).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Wedding Timeline', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _timelineRef.orderBy('time').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: _primaryColor));
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No events. Tap + to add a new one.", style: TextStyle(color: Colors.grey, fontSize: 16)));
          }
          final events = snapshot.data!.docs.map((doc) => TimelineEvent.fromDoc(doc)).toList();
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            itemCount: events.length,
            itemBuilder: (context, index) {
              final event = events[index];
              return _TimelineItem(
                event: event,
                onToggleComplete: () => _toggleCompletion(event.id, event.isCompleted),
                onDelete: () => _deleteEvent(event.id),
                onEdit: () => _showEventDialog(event: event),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: _primaryColor,
        onPressed: () => _showEventDialog(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final TimelineEvent event;
  final VoidCallback onToggleComplete;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const _TimelineItem({
    required this.event,
    required this.onToggleComplete,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Text(event.time,
                    style: TextStyle(fontWeight: FontWeight.bold, color: event.isCompleted ? Colors.green : Colors.black)),
                const SizedBox(height: 8),
                Container(width: 12, height: 12, decoration: BoxDecoration(color: event.isCompleted ? Colors.green : _primaryColor, shape: BoxShape.circle)),
                Container(width: 2, height: 120, color: Colors.grey[300]),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(event.title,
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        decoration: event.isCompleted ? TextDecoration.lineThrough : null,
                        color: event.isCompleted ? Colors.grey[600] : Colors.black)),
                const SizedBox(height: 6),
                Text(event.description, style: TextStyle(color: Colors.grey[700])),
                const SizedBox(height: 8),
                Row(children: [
                  const Icon(Icons.location_on, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Expanded(child: Text(event.location, style: const TextStyle(fontSize: 14))),
                ]),
                const SizedBox(height: 4),
                Row(children: [
                  const Icon(Icons.person, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Expanded(child: Text(event.assigned, style: const TextStyle(fontSize: 14))),
                ]),
                const SizedBox(height: 10),
                Row(children: [
                  GestureDetector(
                    onTap: onToggleComplete,
                    child: Icon(event.isCompleted ? Icons.check_box : Icons.check_box_outline_blank,
                        color: event.isCompleted ? Colors.green : _primaryColor),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(onTap: onEdit, child: const Icon(Icons.edit, color: _primaryColor, size: 20)),
                  const SizedBox(width: 12),
                  TextButton(onPressed: onDelete, child: const Text('Delete', style: TextStyle(color: Colors.red))),
                ]),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
