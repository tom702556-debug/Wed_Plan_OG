import 'package:flutter/material.dart';

class Note {
  final String title;
  final String subtitle;
  final String dateTime;
  final String category;

  Note({
    required this.title,
    required this.subtitle,
    required this.dateTime,
    required this.category,
  });
}

const Map<String, Color> categoryColors = {
  'Venue': Color(0xFF667C8C),
  'Guests': Color(0xFF667C8C),
  'Budget': Color(0xFF667C8C),
  'Tasks': Color(0xFF667C8C),
  'Vendors': Color(0xFF667C8C),
  'Entertainment': Color(0xFF667C8C),
};

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final List<Note> notesList = [
    Note(
      title: 'Wedding Venue Ideas',
      subtitle: 'Grand Ballroom vs Garden Estate',
      dateTime: 'Oct 26, 2024, 10:30 AM',
      category: 'Venue',
    ),
    Note(
      title: 'Contact List Updates',
      subtitle: 'Family and Friends',
      dateTime: 'Oct 25, 2024, 03:15 PM',
      category: 'Guests',
    ),
  ];

  void _addNewNote() {
    String title = '';
    String subtitle = '';
    String category = 'Venue';

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Add New Note'),
          content: SizedBox(
            height: 160,
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: 'Title'),
                  onChanged: (val) => title = val,
                ),
                TextField(
                  decoration: const InputDecoration(labelText: 'Subtitle'),
                  onChanged: (val) => subtitle = val,
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: category,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: categoryColors.keys
                      .map((cat) => DropdownMenuItem(
                            value: cat,
                            child: Text(cat),
                          ))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) category = val;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (title.isNotEmpty && subtitle.isNotEmpty) {
                  setState(() {
                    notesList.insert(
                      0,
                      Note(
                        title: title,
                        subtitle: subtitle,
                        dateTime: '${DateTime.now().toLocal()}'.split('.')[0],
                        category: category,
                      ),
                    );
                  });
                  Navigator.of(ctx).pop();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF667C8C),
              ),
              child: const Text('Add'),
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
        title: const Text(
          'Notes',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        itemCount: notesList.length,
        itemBuilder: (context, index) {
          return _NoteListItem(note: notesList[index]);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewNote,
        backgroundColor: const Color(0xFF667C8C),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _NoteListItem extends StatelessWidget {
  final Note note;

  const _NoteListItem({required this.note});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Color(0xFFE6E6E6), width: 1),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _NoteCategoryTag(category: note.category),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    note.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    note.subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    note.dateTime,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Icon(Icons.chevron_right, color: Colors.grey[400]),
            ),
          ],
        ),
      ),
    );
  }
}

class _NoteCategoryTag extends StatelessWidget {
  final String category;

  const _NoteCategoryTag({required this.category});

  @override
  Widget build(BuildContext context) {
    final color = categoryColors[category] ?? Colors.grey;
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          category.substring(0, 1),
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
    );
  }
}
