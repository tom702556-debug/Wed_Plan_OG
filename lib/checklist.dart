import 'package:flutter/material.dart';

const Color _primaryColor = Color(0xFF667C8C);

class Check extends StatefulWidget {
  const Check({super.key});

  @override
  State<Check> createState() => _CheckState();
}

class _CheckState extends State<Check> {
  int selectedButtonIndex = 0;

  List<String> titl = [
    "Book Venue",
    "Send Save the Dates",
    "Choose Wedding Colours",
    "Hire Photographer",
    "Create Guestlist",
    "Budget Review",
  ];

  List<String> subt = [
    "Confirm wedding date and make deposit payment.",
    "Design and mail save the date cards to all the guests.",
    "Finalise the colour palette for the decorations.",
    "Research and hire a wedding photographer.",
    "Compile initial list of guests for both sides.",
    "Review all the expenses against the allocated budget.",
  ];

  List<bool> checked = List.generate(6, (_) => false);
  List<DateTime?> selectedDates = List.generate(6, (_) => null);
  List<bool> highPriority = List.generate(6, (_) => false);

  Future<void> _pickDate(BuildContext context, int index) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDates[index] ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDates[index] = pickedDate;
      });
    }
  }

  void _addChecklistItem() {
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
            onPressed: () {
              if (titleController.text.isNotEmpty &&
                  descController.text.isNotEmpty) {
                setState(() {
                  titl.add(titleController.text);
                  subt.add(descController.text);
                  checked.add(false);
                  selectedDates.add(null);
                  highPriority.add(false);
                });
                Navigator.pop(context);
              }
            },
            child: const Text("Add", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _editChecklistItem(int index) {
    final titleController = TextEditingController(text: titl[index]);
    final descController = TextEditingController(text: subt[index]);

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
            onPressed: () {
              setState(() {
                titl[index] = titleController.text;
                subt[index] = descController.text;
              });
              Navigator.pop(context);
            },
            child: const Text("Save", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _deleteChecklistItem(int index) {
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
            onPressed: () {
              setState(() {
                titl.removeAt(index);
                subt.removeAt(index);
                checked.removeAt(index);
                selectedDates.removeAt(index);
                highPriority.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: const Text("Delete", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  List<int> getFilteredIndexes() {
    DateTime today = DateTime.now();

    switch (selectedButtonIndex) {
      case 1: // Pending
        return List.generate(titl.length, (i) => i)
            .where((i) => !checked[i])
            .toList();
      case 2: // Completed
        return List.generate(titl.length, (i) => i)
            .where((i) => checked[i])
            .toList();
      case 3: // Upcoming
        return List.generate(titl.length, (i) => i)
            .where((i) => selectedDates[i] != null && selectedDates[i]!.isAfter(today))
            .toList();
      case 4: // Overdue
        return List.generate(titl.length, (i) => i)
            .where((i) =>
                selectedDates[i] != null &&
                selectedDates[i]!.isBefore(today) &&
                !checked[i])
            .toList();
      case 5: // High Priority
        return List.generate(titl.length, (i) => i)
            .where((i) => highPriority[i])
            .toList();
      case 6: // Today
        return List.generate(titl.length, (i) => i)
            .where((i) {
              if (selectedDates[i] == null) return false;
              final d = selectedDates[i]!;
              return d.day == today.day &&
                  d.month == today.month &&
                  d.year == today.year;
            })
            .toList();
      default: // All Tasks
        return List.generate(titl.length, (i) => i);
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

    final filteredIndexes = getFilteredIndexes();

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
              child: filteredIndexes.isEmpty
                  ? const Center(child: Text("No tasks found"))
                  : ListView.builder(
                      itemCount: filteredIndexes.length,
                      itemBuilder: (context, index) {
                        final i = filteredIndexes[index];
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
                                    value: checked[i],
                                    activeColor: _primaryColor,
                                    onChanged: (val) =>
                                        setState(() => checked[i] = val ?? false),
                                  ),
                                  title: Text(
                                    titl[i],
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: highPriority[i]
                                          ? Colors.red
                                          : Colors.black,
                                    ),
                                  ),
                                  subtitle: Text(
                                    subt[i],
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  trailing: PopupMenuButton<String>(
                                    onSelected: (val) {
                                      if (val == 'edit') _editChecklistItem(i);
                                      if (val == 'delete') _deleteChecklistItem(i);
                                      if (val == 'priority') {
                                        setState(() {
                                          highPriority[i] = !highPriority[i];
                                        });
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
                                              color: highPriority[i]
                                                  ? Colors.red
                                                  : _primaryColor,
                                            ),
                                            const SizedBox(width: 8),
                                            Text(highPriority[i]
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
                                      onPressed: () => _pickDate(context, i),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      selectedDates[i] == null
                                          ? "Select a date"
                                          : "${selectedDates[i]!.day}-${selectedDates[i]!.month}-${selectedDates[i]!.year}",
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
