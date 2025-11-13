// import 'package:flutter/material.dart';

// const Color _primaryColor = Color(0xFF667C8C);

// class Check extends StatefulWidget {
//   const Check({super.key});

//   @override
//   State<Check> createState() => _CheckState();
// }

// class _CheckState extends State<Check> {
//   int selectedButtonIndex = 0;

//   List<String> titl = [
//     "Book Venue",
//     "Send Save the Dates",
//     "Choose Wedding Colours",
//     "Hire Photographer",
//     "Create Guestlist",
//     "Budget Review",
//   ];

//   List<String> subt = [
//     "Confirm wedding date and make deposit payment.",
//     "Design and mail save the date cards to all the guests.",
//     "Finalise the colour palette for the decorations.",
//     "Research and hire a wedding photographer.",
//     "Compile initial list of guests for both sides.",
//     "Review all the expenses against the allocated budget.",
//   ];

//   List<bool> checked = List.generate(6, (_) => false);
//   List<DateTime?> selectedDates = List.generate(6, (_) => null);
//   List<bool> highPriority = List.generate(6, (_) => false);

//   Future<void> _pickDate(BuildContext context, int index) async {
//     final DateTime? pickedDate = await showDatePicker(
//       context: context,
//       initialDate: selectedDates[index] ?? DateTime.now(),
//       firstDate: DateTime(2020),
//       lastDate: DateTime(2035),
//     );

//     if (pickedDate != null) {
//       setState(() {
//         selectedDates[index] = pickedDate;
//       });
//     }
//   }

//   void _addChecklistItem() {
//     final titleController = TextEditingController();
//     final descController = TextEditingController();

//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text("Add New Checklist"),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextField(
//               controller: titleController,
//               decoration: const InputDecoration(labelText: "Task Title"),
//             ),
//             TextField(
//               controller: descController,
//               decoration: const InputDecoration(labelText: "Task Description"),
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Cancel"),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
//             onPressed: () {
//               if (titleController.text.isNotEmpty &&
//                   descController.text.isNotEmpty) {
//                 setState(() {
//                   titl.add(titleController.text);
//                   subt.add(descController.text);
//                   checked.add(false);
//                   selectedDates.add(null);
//                   highPriority.add(false);
//                 });
//                 Navigator.pop(context);
//               }
//             },
//             child: const Text("Add", style: TextStyle(color: Colors.white)),
//           ),
//         ],
//       ),
//     );
//   }

//   void _editChecklistItem(int index) {
//     final titleController = TextEditingController(text: titl[index]);
//     final descController = TextEditingController(text: subt[index]);

//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text("Edit Checklist"),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextField(
//               controller: titleController,
//               decoration: const InputDecoration(labelText: "Task Title"),
//             ),
//             TextField(
//               controller: descController,
//               decoration: const InputDecoration(labelText: "Task Description"),
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Cancel"),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
//             onPressed: () {
//               setState(() {
//                 titl[index] = titleController.text;
//                 subt[index] = descController.text;
//               });
//               Navigator.pop(context);
//             },
//             child: const Text("Save", style: TextStyle(color: Colors.white)),
//           ),
//         ],
//       ),
//     );
//   }

//   void _deleteChecklistItem(int index) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text("Delete Checklist"),
//         content: const Text("Are you sure you want to delete this task?"),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Cancel"),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//             onPressed: () {
//               setState(() {
//                 titl.removeAt(index);
//                 subt.removeAt(index);
//                 checked.removeAt(index);
//                 selectedDates.removeAt(index);
//                 highPriority.removeAt(index);
//               });
//               Navigator.pop(context);
//             },
//             child: const Text("Delete", style: TextStyle(color: Colors.white)),
//           ),
//         ],
//       ),
//     );
//   }

//   List<int> getFilteredIndexes() {
//     DateTime today = DateTime.now();

//     switch (selectedButtonIndex) {
//       case 1: // Pending
//         return List.generate(titl.length, (i) => i)
//             .where((i) => !checked[i])
//             .toList();
//       case 2: // Completed
//         return List.generate(titl.length, (i) => i)
//             .where((i) => checked[i])
//             .toList();
//       case 3: // Upcoming
//         return List.generate(titl.length, (i) => i)
//             .where((i) => selectedDates[i] != null && selectedDates[i]!.isAfter(today))
//             .toList();
//       case 4: // Overdue
//         return List.generate(titl.length, (i) => i)
//             .where((i) =>
//                 selectedDates[i] != null &&
//                 selectedDates[i]!.isBefore(today) &&
//                 !checked[i])
//             .toList();
//       case 5: // High Priority
//         return List.generate(titl.length, (i) => i)
//             .where((i) => highPriority[i])
//             .toList();
//       case 6: // Today
//         return List.generate(titl.length, (i) => i)
//             .where((i) {
//               if (selectedDates[i] == null) return false;
//               final d = selectedDates[i]!;
//               return d.day == today.day &&
//                   d.month == today.month &&
//                   d.year == today.year;
//             })
//             .toList();
//       default: // All Tasks
//         return List.generate(titl.length, (i) => i);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final buttonLabels = [
//       "All Tasks",
//       "Pending",
//       "Completed",
//       "Upcoming",
//       "Overdue",
//       "High Priority",
//       "Today"
//     ];

//     final filteredIndexes = getFilteredIndexes();

//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: const Center(
//           child: Text(
//             "Checklist",
//             style: TextStyle(
//               color: Colors.black,
//               fontSize: 28,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             SizedBox(
//               height: 140,
//               child: GridView.builder(
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 3,
//                   childAspectRatio: 3,
//                   crossAxisSpacing: 5,
//                   mainAxisSpacing: 5,
//                 ),
//                 itemCount: buttonLabels.length,
//                 itemBuilder: (context, index) {
//                   return ElevatedButton(
//                     onPressed: () {
//                       setState(() {
//                         selectedButtonIndex = index;
//                       });
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: selectedButtonIndex == index
//                           ? _primaryColor
//                           : Colors.grey[200],
//                     ),
//                     child: Text(
//                       buttonLabels[index],
//                       style: TextStyle(
//                         color: selectedButtonIndex == index
//                             ? Colors.white
//                             : Colors.black87,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//             const SizedBox(height: 10),
//             Expanded(
//               child: filteredIndexes.isEmpty
//                   ? const Center(child: Text("No tasks found"))
//                   : ListView.builder(
//                       itemCount: filteredIndexes.length,
//                       itemBuilder: (context, index) {
//                         final i = filteredIndexes[index];
//                         return Card(
//                           margin: const EdgeInsets.symmetric(vertical: 10),
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.all(12.0),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 ListTile(
//                                   contentPadding: EdgeInsets.zero,
//                                   leading: Checkbox(
//                                     value: checked[i],
//                                     activeColor: _primaryColor,
//                                     onChanged: (val) =>
//                                         setState(() => checked[i] = val ?? false),
//                                   ),
//                                   title: Text(
//                                     titl[i],
//                                     style: TextStyle(
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.w600,
//                                       color: highPriority[i]
//                                           ? Colors.red
//                                           : Colors.black,
//                                     ),
//                                   ),
//                                   subtitle: Text(
//                                     subt[i],
//                                     style: const TextStyle(
//                                       fontSize: 15,
//                                       fontWeight: FontWeight.w500,
//                                       color: Colors.black87,
//                                     ),
//                                   ),
//                                   trailing: PopupMenuButton<String>(
//                                     onSelected: (val) {
//                                       if (val == 'edit') _editChecklistItem(i);
//                                       if (val == 'delete') _deleteChecklistItem(i);
//                                       if (val == 'priority') {
//                                         setState(() {
//                                           highPriority[i] = !highPriority[i];
//                                         });
//                                       }
//                                     },
//                                     itemBuilder: (context) => [
//                                       const PopupMenuItem(
//                                         value: 'edit',
//                                         child: Row(
//                                           children: [
//                                             Icon(Icons.edit, color: _primaryColor),
//                                             SizedBox(width: 8),
//                                             Text("Edit"),
//                                           ],
//                                         ),
//                                       ),
//                                       const PopupMenuItem(
//                                         value: 'delete',
//                                         child: Row(
//                                           children: [
//                                             Icon(Icons.delete, color: Colors.red),
//                                             SizedBox(width: 8),
//                                             Text("Delete"),
//                                           ],
//                                         ),
//                                       ),
//                                       PopupMenuItem(
//                                         value: 'priority',
//                                         child: Row(
//                                           children: [
//                                             Icon(
//                                               Icons.priority_high,
//                                               color: highPriority[i]
//                                                   ? Colors.red
//                                                   : _primaryColor,
//                                             ),
//                                             const SizedBox(width: 8),
//                                             Text(highPriority[i]
//                                                 ? "Unmark High Priority"
//                                                 : "Mark High Priority"),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 const SizedBox(height: 10),
//                                 Row(
//                                   children: [
//                                     IconButton(
//                                       icon: const Icon(
//                                         Icons.calendar_today_outlined,
//                                         color: _primaryColor,
//                                       ),
//                                       onPressed: () => _pickDate(context, i),
//                                     ),
//                                     const SizedBox(width: 8),
//                                     Text(
//                                       selectedDates[i] == null
//                                           ? "Select a date"
//                                           : "${selectedDates[i]!.day}-${selectedDates[i]!.month}-${selectedDates[i]!.year}",
//                                       style: const TextStyle(
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.w500,
//                                         color: Colors.black87,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: _primaryColor,
//         onPressed: _addChecklistItem,
//         child: const Icon(Icons.add, color: Colors.white, size: 28),
//       ),
//     );
//   }
// }
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

const Color _primaryColor = Color(0xFF667C8C);

class ChecklistItem {
  final String? docId;
  final String title;
  final String description;
  final bool checked;
  final DateTime? dueDate;
  final bool highPriority;

  ChecklistItem({
    this.docId,
    required this.title,
    required this.description,
    this.checked = false,
    this.dueDate,
    this.highPriority = false,
  });

  factory ChecklistItem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ChecklistItem(
      docId: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      checked: data['checked'] ?? false,
      dueDate: data['dueDate'] != null
          ? (data['dueDate'] as Timestamp).toDate()
          : null,
      highPriority: data['highPriority'] ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'checked': checked,
      'dueDate': dueDate != null ? Timestamp.fromDate(dueDate!) : null,
      'highPriority': highPriority,
    };
  }
}

class Check extends StatefulWidget {
  const Check({super.key});

  @override
  State<Check> createState() => _CheckState();
}

class _CheckState extends State<Check> {
  int selectedButtonIndex = 0;
  bool _isAdding = false;

  final CollectionReference _itemsCol =
      FirebaseFirestore.instance.collection('checklist');

  final List<ChecklistItem> _items = [];

  late StreamSubscription<QuerySnapshot> _subscription;

  @override
  void initState() {
    super.initState();
    _listenToItems();
    _seedInitialData(); // Seed once
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  // Seed initial 6 tasks (only if collection is empty)
  Future<void> _seedInitialData() async {
    final snapshot = await _itemsCol.get();
    if (snapshot.docs.isEmpty) {
      final initialTasks = [
        {
          'title': "Book Venue",
          'description': "Confirm wedding date and make deposit payment.",
          'checked': false,
          'dueDate': null,
          'highPriority': true,
        },
        {
          'title': "Send Save the Dates",
          'description': "Design and mail save the date cards to all the guests.",
          'checked': false,
          'dueDate': null,
          'highPriority': false,
        },
        {
          'title': "Choose Wedding Colours",
          'description': "Finalise the colour palette for the decorations.",
          'checked': false,
          'dueDate': null,
          'highPriority': false,
        },
        {
          'title': "Hire Photographer",
          'description': "Research and hire a wedding photographer.",
          'checked': false,
          'dueDate': null,
          'highPriority': true,
        },
        {
          'title': "Create Guestlist",
          'description': "Compile initial list of guests for both sides.",
          'checked': false,
          'dueDate': null,
          'highPriority': false,
        },
        {
          'title': "Budget Review",
          'description': "Review all the expenses against the allocated budget.",
          'checked': false,
          'dueDate': null,
          'highPriority': false,
        },
      ];
      for (var task in initialTasks) {
        await _itemsCol.add(task);
      }
    }
  }

  void _listenToItems() {
    _subscription = _itemsCol.snapshots().listen(
      (snapshot) {
        _items.clear();
        for (var doc in snapshot.docs) {
          _items.add(ChecklistItem.fromFirestore(doc));
        }
        if (mounted) setState(() {});
      },
      onError: (e) {
        print('Firestore error: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Sync error: $e')),
          );
        }
      },
    );
  }

  List<ChecklistItem> _getFilteredItems() {
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);

    switch (selectedButtonIndex) {
      case 1: // Pending
        return _items.where((i) => !i.checked).toList();
      case 2: // Completed
        return _items.where((i) => i.checked).toList();
      case 3: // Upcoming
        return _items
            .where((i) => i.dueDate != null && i.dueDate!.isAfter(today))
            .toList();
      case 4: // Overdue
        return _items
            .where((i) =>
                i.dueDate != null && i.dueDate!.isBefore(today) && !i.checked)
            .toList();
      case 5: // High Priority
        return _items.where((i) => i.highPriority).toList();
      case 6: // Today
        return _items.where((i) {
          if (i.dueDate == null) return false;
          final d = DateTime(i.dueDate!.year, i.dueDate!.month, i.dueDate!.day);
          return d == todayDate;
        }).toList();
      default: // All Tasks
        return _items;
    }
  }

  Future<void> _addChecklistItem() async {
    final titleController = TextEditingController();
    final descController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add New Checklist"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Task Title"),
            ),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: "Task Description"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
            onPressed: _isAdding
                ? null
                : () async {
                    if (titleController.text.trim().isEmpty ||
                        descController.text.trim().isEmpty) return;

                    setState(() => _isAdding = true);
                    try {
                      await _itemsCol.add({
                        'title': titleController.text.trim(),
                        'description': descController.text.trim(),
                        'checked': false,
                        'dueDate': null,
                        'highPriority': false,
                      });
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Failed to add: $e')),
                        );
                      }
                    }
                    if (mounted) setState(() => _isAdding = false);
                    Navigator.pop(context);
                  },
            child: _isAdding
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                        color: Colors.white, strokeWidth: 2),
                  )
                : const Text("Add", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _editChecklistItem(ChecklistItem item) {
    final titleController = TextEditingController(text: item.title);
    final descController = TextEditingController(text: item.description);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Checklist"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Task Title"),
            ),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: "Task Description"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
            onPressed: () async {
              final updated = ChecklistItem(
                docId: item.docId,
                title: titleController.text.trim(),
                description: descController.text.trim(),
                checked: item.checked,
                dueDate: item.dueDate,
                highPriority: item.highPriority,
              );
              if (item.docId != null) {
                await _itemsCol.doc(item.docId).update(updated.toFirestore());
              }
              Navigator.pop(context);
            },
            child: const Text("Save", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _deleteChecklistItem(ChecklistItem item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Checklist"),
        content: const Text("Are you sure you want to delete this task?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              if (item.docId != null) {
                await _itemsCol.doc(item.docId).delete();
              }
              Navigator.pop(context);
            },
            child: const Text("Delete", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDate(BuildContext context, int index) async {
    final item = _getFilteredItems()[index];
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: item.dueDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (pickedDate != null && item.docId != null) {
      final updated = ChecklistItem(
        docId: item.docId,
        title: item.title,
        description: item.description,
        checked: item.checked,
        dueDate: pickedDate,
        highPriority: item.highPriority,
      );
      await _itemsCol.doc(item.docId).update(updated.toFirestore());
    }
  }

  @override
  Widget build(BuildContext context) {
    final buttonLabels = [
      "All Tasks",
      "Pending",
      "Completed",
      "Upcoming",
      "Overdue",
      "High Priority",
      "Today"
    ];

    final filteredItems = _getFilteredItems();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Center(
          child: Text(
            "Checklist",
            style: TextStyle(
              color: Colors.black,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(
              height: 140,
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 3,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,
                ),
                itemCount: buttonLabels.length,
                itemBuilder: (context, index) {
                  return ElevatedButton(
                    onPressed: () {
                      setState(() {
                        selectedButtonIndex = index;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: selectedButtonIndex == index
                          ? _primaryColor
                          : Colors.grey[200],
                    ),
                    child: Text(
                      buttonLabels[index],
                      style: TextStyle(
                        color: selectedButtonIndex == index
                            ? Colors.white
                            : Colors.black87,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: filteredItems.isEmpty
                  ? const Center(child: Text("No tasks found"))
                  : ListView.builder(
                      itemCount: filteredItems.length,
                      itemBuilder: (context, index) {
                        final item = filteredItems[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 10),
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: Checkbox(
                                    value: item.checked,
                                    activeColor: _primaryColor,
                                    onChanged: (val) async {
                                      if (item.docId != null) {
                                        await _itemsCol.doc(item.docId).update({
                                          'checked': val ?? false,
                                        });
                                      }
                                    },
                                  ),
                                  title: Text(
                                    item.title,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: item.highPriority
                                          ? Colors.red
                                          : Colors.black,
                                    ),
                                  ),
                                  subtitle: Text(
                                    item.description,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  trailing: PopupMenuButton<String>(
                                    onSelected: (val) {
                                      if (val == 'edit') _editChecklistItem(item);
                                      if (val == 'delete') _deleteChecklistItem(item);
                                      if (val == 'priority') {
                                        if (item.docId != null) {
                                          _itemsCol.doc(item.docId).update({
                                            'highPriority': !item.highPriority,
                                          });
                                        }
                                      }
                                    },
                                    itemBuilder: (context) => [
                                      const PopupMenuItem(
                                        value: 'edit',
                                        child: Row(
                                          children: [
                                            Icon(Icons.edit, color: _primaryColor),
                                            SizedBox(width: 8),
                                            Text("Edit"),
                                          ],
                                        ),
                                      ),
                                      const PopupMenuItem(
                                        value: 'delete',
                                        child: Row(
                                          children: [
                                            Icon(Icons.delete, color: Colors.red),
                                            SizedBox(width: 8),
                                            Text("Delete"),
                                          ],
                                        ),
                                      ),
                                      PopupMenuItem(
                                        value: 'priority',
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.priority_high,
                                              color: item.highPriority
                                                  ? Colors.red
                                                  : _primaryColor,
                                            ),
                                            const SizedBox(width: 8),
                                            Text(item.highPriority
                                                ? "Unmark High Priority"
                                                : "Mark High Priority"),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.calendar_today_outlined,
                                        color: _primaryColor,
                                      ),
                                      onPressed: () => _pickDate(context, index),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      item.dueDate == null
                                          ? "Select a date"
                                          : "${item.dueDate!.day}-${item.dueDate!.month}-${item.dueDate!.year}",
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: _primaryColor,
        onPressed: _addChecklistItem,
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }
}