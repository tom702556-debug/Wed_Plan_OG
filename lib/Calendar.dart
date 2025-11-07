import 'package:flutter/material.dart';

const Color _primaryColor = Color(0xFF6A5ACD); // Deep Slate Blue/Purple

class TimelineEvent {
  final String time;
  final String title;
  final String description;
  final String location;
  final String assigned;
  bool isCompleted;

  TimelineEvent({
    required this.time,
    required this.title,
    required this.description,
    required this.location,
    required this.assigned,
    this.isCompleted = false,
  });
}

class WeddingCalendarScreen extends StatefulWidget {
  const WeddingCalendarScreen({super.key});

  @override
  State<WeddingCalendarScreen> createState() => _WeddingCalendarScreenState();
}

class _WeddingCalendarScreenState extends State<WeddingCalendarScreen> {
  final List<TimelineEvent> events = [
    TimelineEvent(
      time: '08:00 AM',
      title: 'Hair & Makeup Session',
      description: 'Bride and bridesmaids get ready at the bridal suite. Ensure light breakfast is available.',
      location: 'Grand Hotel Bridal Suite',
      assigned: 'Sarah (MUA) & Lily (Hair)',
    ),
    TimelineEvent(
      time: '10:00 AM',
      title: 'Groom & Groomsmen Prep',
      description: 'Groom and groomsmen get dressed and gather for pre-ceremony photos.',
      location: 'Grand Hotel Groomsmen Lounge',
      assigned: 'Mark (Best Man)',
    ),
    TimelineEvent(
      time: '12:00 PM',
      title: 'First Look Imageshoot',
      description: 'Private first look session for the couple, followed by couple portraits.',
      location: 'Botanical Gardens Gazebo',
      assigned: 'Michael (Photographer)',
      isCompleted: true,
    ),
  ];

  void _toggleCompletion(int index) {
    setState(() {
      events[index].isCompleted = !events[index].isCompleted;
    });
  }

  void _deleteEvent(int index) {
    setState(() {
      events.removeAt(index);
    });
  }

  void _addNewEvent() {
    final timeController = TextEditingController();
    final titleController = TextEditingController();
    final descController = TextEditingController();
    final locationController = TextEditingController();
    final assignedController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add New Timeline Event"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: timeController,
                  decoration: const InputDecoration(
                    labelText: "Time (e.g., 02:00 PM)",
                  ),
                ),
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: "Title",
                  ),
                ),
                TextField(
                  controller: descController,
                  decoration: const InputDecoration(
                    labelText: "Description",
                  ),
                  maxLines: 2,
                ),
                TextField(
                  controller: locationController,
                  decoration: const InputDecoration(
                    labelText: "Location",
                  ),
                ),
                TextField(
                  controller: assignedController,
                  decoration: const InputDecoration(
                    labelText: "Assigned To",
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
              onPressed: () {
                if (timeController.text.isNotEmpty &&
                    titleController.text.isNotEmpty &&
                    descController.text.isNotEmpty &&
                    locationController.text.isNotEmpty &&
                    assignedController.text.isNotEmpty) {
                  setState(() {
                    events.add(TimelineEvent(
                      time: timeController.text,
                      title: titleController.text,
                      description: descController.text,
                      location: locationController.text,
                      assigned: assignedController.text,
                    ));
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text("Add", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Wedding Timeline',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: OutlinedButton.icon(
              onPressed: _addNewEvent,
              icon: const Icon(Icons.add_circle_outline, color: _primaryColor),
              label: const Text('Add New Timeline Item', style: TextStyle(color: _primaryColor)),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: _primaryColor),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
          ...events.asMap().entries.map((entry) {
            int index = entry.key;
            TimelineEvent event = entry.value;
            return _TimelineItem(
              event: event,
              onToggleComplete: () => _toggleCompletion(index),
              onDelete: () => _deleteEvent(index),
            );
          }).toList(),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final TimelineEvent event;
  final VoidCallback onToggleComplete;
  final VoidCallback onDelete;

  const _TimelineItem({
    required this.event,
    required this.onToggleComplete,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Text(
                  event.time,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: event.isCompleted ? Colors.green : Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: event.isCompleted ? Colors.green : _primaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
                Container(width: 2, height: 120, color: Colors.grey[300]),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      decoration: event.isCompleted ? TextDecoration.lineThrough : null,
                      color: event.isCompleted ? Colors.grey[600] : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(event.description, style: TextStyle(color: Colors.grey[700])),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Expanded(child: Text(event.location, style: const TextStyle(fontSize: 14))),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.person, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Expanded(child: Text(event.assigned, style: const TextStyle(fontSize: 14))),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: onToggleComplete,
                        child: Icon(
                          event.isCompleted ? Icons.check_box : Icons.check_box_outline_blank,
                          color: event.isCompleted ? Colors.green : _primaryColor,
                        ),
                      ),
                      const SizedBox(width: 10),
                      TextButton(
                        onPressed: () {
   
                        },
                        child: const Text('Edit', style: TextStyle(color: _primaryColor)),
                      ),
                      TextButton(
                        onPressed: onDelete,
                        child: const Text('Delete', style: TextStyle(color: Colors.red)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
