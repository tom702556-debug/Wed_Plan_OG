import 'package:flutter/material.dart';

const Color _primaryColor = Color(0xFF667C8C);
const Color _spentColor = Color(0xFF667C8C);
const Color _allocatedColor = Color(0xFF879BAB);
const Color _remainingColor = Colors.green;

class BudgetCategory {
  String name;
  double allocated;
  double spent;

  BudgetCategory({
    required this.name,
    required this.allocated,
    required this.spent,
  });

  double get remaining => allocated - spent;
}

class BudgetTrackerScreen extends StatefulWidget {
  const BudgetTrackerScreen({super.key});

  @override
  State<BudgetTrackerScreen> createState() => _BudgetTrackerScreenState();
}

class _BudgetTrackerScreenState extends State<BudgetTrackerScreen> {
  double totalBudget = 42000.0;
  double totalSpent = 36800.0;
  double totalRemaining = 5200.0;

  final List<BudgetCategory> categories = [
    BudgetCategory(name: 'Venue', allocated: 20000, spent: 18000),
    BudgetCategory(name: 'Catering', allocated: 10000, spent: 8500),
    BudgetCategory(name: 'Attire', allocated: 5000, spent: 4800),
    BudgetCategory(name: 'Decorations', allocated: 3000, spent: 2500),
    BudgetCategory(name: 'Photography', allocated: 4000, spent: 3000),
  ];

  void _updateTotals() {
    totalSpent = categories.fold(0, (sum, c) => sum + c.spent);
    totalRemaining = totalBudget - totalSpent;
  }

  void _setOverallBudget() {
    showDialog(
      context: context,
      builder: (context) {
        final controller = TextEditingController(
          text: totalBudget.toStringAsFixed(0),
        );
        return AlertDialog(
          title: const Text('Set Overall Budget'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Enter new budget'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
              onPressed: () {
                setState(() {
                  totalBudget = double.tryParse(controller.text) ?? totalBudget;
                  _updateTotals();
                });
                Navigator.pop(context);
              },
              child: const Text('Save', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _addNewCategory() {
    String name = '';
    double allocated = 0;
    double spent = 0;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add New Category'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: 'Category Name'),
                  onChanged: (value) => name = value,
                ),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Allocated Amount',
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (value) => allocated = double.tryParse(value) ?? 0,
                ),
                TextField(
                  decoration: const InputDecoration(labelText: 'Spent Amount'),
                  keyboardType: TextInputType.number,
                  onChanged: (value) => spent = double.tryParse(value) ?? 0,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
              onPressed: () {
                if (name.isNotEmpty) {
                  setState(() {
                    categories.add(
                      BudgetCategory(
                        name: name,
                        allocated: allocated,
                        spent: spent,
                      ),
                    );
                    _updateTotals();
                  });
                }
                Navigator.pop(context);
              },
              child: const Text('Add', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _editCategory(int index) {
    final category = categories[index];
    final nameController = TextEditingController(text: category.name);
    final allocatedController = TextEditingController(
      text: category.allocated.toString(),
    );
    final spentController = TextEditingController(
      text: category.spent.toString(),
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Category'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Category Name'),
                ),
                TextField(
                  controller: allocatedController,
                  decoration: const InputDecoration(
                    labelText: 'Allocated Amount',
                  ),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: spentController,
                  decoration: const InputDecoration(labelText: 'Spent Amount'),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
              onPressed: () {
                setState(() {
                  category.name = nameController.text;
                  category.allocated =
                      double.tryParse(allocatedController.text) ??
                      category.allocated;
                  category.spent =
                      double.tryParse(spentController.text) ?? category.spent;
                  _updateTotals();
                });
                Navigator.pop(context);
              },
              child: const Text('Save', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _deleteCategory(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Category'),
          content: const Text('Are you sure you want to delete this category?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                setState(() {
                  categories.removeAt(index);
                  _updateTotals();
                });
                Navigator.pop(context);
              },
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.white),
              ),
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
          'Budget Tracker',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: _primaryColor),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildOverallSummary(),
          const SizedBox(height: 30),
          const Text(
            'Spending Overview',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          _buildSpendingOverviewChart(),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Budget Categories',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton.icon(
                onPressed: _addNewCategory,
                icon: const Icon(Icons.add_circle_outline, size: 18),
                label: const Text('+ Add New Category'),
                style: TextButton.styleFrom(foregroundColor: _primaryColor),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...categories.asMap().entries.map((entry) {
            int index = entry.key;
            BudgetCategory category = entry.value;
            return _BudgetCategoryItem(
              category: category,
              onEdit: () => _editCategory(index),
              onDelete: () => _deleteCategory(index),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildOverallSummary() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Overall Budget Summary',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSummaryBox(
              label: 'Total Budget',
              amount: 'Rs/-${totalBudget.toStringAsFixed(0)}',
              color: Colors.grey,
            ),
            const SizedBox(width: 10),
            _buildSummaryBox(
              label: 'Total Spent',
              amount: 'Rs/-${totalSpent.toStringAsFixed(0)}',
              color: _spentColor,
            ),
            const SizedBox(width: 10),
            _buildSummaryBox(
              label: 'Remaining',
              amount: 'Rs/-${totalRemaining.toStringAsFixed(0)}',
              color: _remainingColor,
              isRemaining: true,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Center(
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: _primaryColor,
              side: const BorderSide(color: _primaryColor),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            onPressed: _setOverallBudget,
            child: const Text('Set Overall Budget'),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryBox({
    required String label,
    required String amount,
    required Color color,
    bool isRemaining = false,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 12, color: color)),
            const SizedBox(height: 4),
            Text(
              amount,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isRemaining ? _remainingColor : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpendingOverviewChart() {
    double maxAllocation = categories
        .map((c) => c.allocated)
        .fold(0, (a, b) => a > b ? a : b);
    if (maxAllocation == 0) maxAllocation = 1;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: categories
              .map(
                (c) =>
                    _ChartBarGroup(category: c, maxAllocation: maxAllocation),
              )
              .toList(),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: categories
              .map((c) => Text(c.name, style: const TextStyle(fontSize: 12)))
              .toList(),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            _ChartLegendItem(label: 'Spent', color: _spentColor),
            SizedBox(width: 20),
            _ChartLegendItem(label: 'Allocated', color: _allocatedColor),
          ],
        ),
      ],
    );
  }
}

class _ChartBarGroup extends StatelessWidget {
  final BudgetCategory category;
  final double maxAllocation;
  const _ChartBarGroup({required this.category, required this.maxAllocation});

  @override
  Widget build(BuildContext context) {
    const double barWidth = 12.0;
    const double maxHeight = 100.0;

    double spentHeight = (category.spent / maxAllocation) * maxHeight;
    double allocatedHeight = (category.allocated / maxAllocation) * maxHeight;

    return SizedBox(
      height: maxHeight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: barWidth,
            height: spentHeight,
            decoration: BoxDecoration(
              color: _spentColor,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 4),
          Container(
            width: barWidth,
            height: allocatedHeight,
            decoration: BoxDecoration(
              color: _allocatedColor,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartLegendItem extends StatelessWidget {
  final String label;
  final Color color;
  const _ChartLegendItem({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}

class _BudgetCategoryItem extends StatelessWidget {
  final BudgetCategory category;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _BudgetCategoryItem({
    required this.category,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final double progress = category.spent / category.allocated;
    final String remainingText =
        'Rs/-${category.remaining.toStringAsFixed(0)} left';

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE6E6E6), width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                category.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                remainingText,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: category.remaining > 0 ? _remainingColor : Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation<Color>(_primaryColor),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Allocated: Rs/-${category.allocated.toStringAsFixed(0)}',
                style: const TextStyle(fontSize: 12, color: Colors.black),
              ),
              Text(
                'Spent: Rs/-${category.spent.toStringAsFixed(0)}',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              TextButton(
                onPressed: onEdit,
                child: const Text(
                  'Edit',
                  style: TextStyle(color: _primaryColor),
                ),
              ),
              TextButton(
                onPressed: onDelete,
                child: const Text(
                  'Delete',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
