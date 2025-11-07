import 'package:flutter/material.dart';

const Color _primaryColor = Color(0xFF667C8C);

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final List<Map<String, dynamic>> tasks = [
    {'task': 'Book photographer', 'date': 'Aug 15', 'isDone': true},
    {'task': 'Send out save-the-dates', 'date': 'Sep 01', 'isDone': true},
    {'task': 'Finalize menu with caterer', 'date': 'Sep 20', 'isDone': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Dashboard',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: _primaryColor,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        children: <Widget>[
          _buildVenueCard(),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 400) {
                return Column(
                  children: [
                    _buildCountdownCard(),
                    const SizedBox(height: 16),
                    _buildBudgetOverviewCard(),
                  ],
                );
              } else {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildCountdownCard()),
                    const SizedBox(width: 16),
                    Expanded(child: _buildBudgetOverviewCard()),
                  ],
                );
              }
            },
          ),
          const SizedBox(height: 20),
          _buildChecklistSection(),
          const SizedBox(height: 20),
          _buildQuickAccessSection(),
          const SizedBox(height: 40),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: _primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildVenueCard() {
    return Card(
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Container(
        height: 250,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_dKwSDGqT0yxr6z4qyST4cuj0PREwlde3uw&s',
                fit: BoxFit.cover,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.5), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.center,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'The Grand Manor Estate',
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  const SizedBox(height: 4),
                  const Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.white, size: 16),
                      SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          '123 Serenity Lane, Evergreen, NY',
                          style: TextStyle(fontSize: 14, color: Colors.white),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0)),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('View Venue Details',
                            style:
                                TextStyle(color: Colors.white, fontSize: 16)),
                        SizedBox(width: 4),
                        Icon(Icons.chevron_right, color: Colors.white),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCountdownCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
          const Text('Wedding Countdown', style: TextStyle(fontSize: 14, color: Colors.grey)),
          const SizedBox(height: 4),
          Text('348',
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: _primaryColor)),
          const Text('Days Left', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          const SizedBox(height: 12),
          const Text('October 26, 2024', style: TextStyle(fontSize: 14, color: Colors.grey)),
        ]),
      ),
    );
  }

  Widget _buildBudgetOverviewCard() {
    const double spent = 1300000.00;
    const double totalBudget = 2500000.00;
    final double progress = spent / totalBudget;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              const Text('Budget Overview', style: TextStyle(fontSize: 14, color: Colors.grey)),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(50, 20)),
                child: Text('View Details >', style: TextStyle(color: _primaryColor, fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('₹13,00,000', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
          const Text('out of ₹25,00,000 budgeted', style: TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(_primaryColor),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const <Widget>[
              Text('Spent: ₹13,00,000', style: TextStyle(fontSize: 12, color: Colors.black87)),
              Text('Remaining: ₹12,00,000', style: TextStyle(fontSize: 12, color: Colors.black87)),
            ],
          ),
        ]),
      ),
    );
  }

  Widget _buildChecklistSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text('Your Checklist', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          TextButton(
            onPressed: () {},
            child: Text('View All Tasks >', style: TextStyle(color: _primaryColor)),
          ),
        ]),
        const SizedBox(height: 8),
        Row(
          children: [
            Text('Progress:', style: TextStyle(fontSize: 14, color: Colors.grey[600])),
            const SizedBox(width: 8),
            const Text('15 tasks completed 15 pending', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          ],
        ),
        const SizedBox(height: 10),
        ...tasks.map((taskData) => _buildTaskListItem(taskData)).toList(),
      ],
    );
  }

  Widget _buildTaskListItem(Map<String, dynamic> taskData) {
    final bool isDone = taskData['isDone'];
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE6E6E6), width: 1)),
      ),
      child: Row(
        children: <Widget>[
          Icon(isDone ? Icons.check_circle : Icons.radio_button_unchecked,
              color: isDone ? Colors.green : Colors.grey[400]),
          const SizedBox(width: 12),
          Expanded(
            child: Text(taskData['task'],
                style: TextStyle(
                    fontSize: 16,
                    decoration: isDone ? TextDecoration.lineThrough : TextDecoration.none,
                    color: isDone ? Colors.grey : Colors.black)),
          ),
          Text(taskData['date'],
              style: TextStyle(
                  fontSize: 14,
                  color: isDone ? Colors.grey : _primaryColor,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildQuickAccessSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text('Quick Access', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            _QuickAccessItem(icon: Icons.group, label: 'Guests'),
            _QuickAccessItem(icon: Icons.handshake, label: 'Vendors'),
            _QuickAccessItem(icon: Icons.card_giftcard, label: 'Gifts'),
            _QuickAccessItem(icon: Icons.location_city, label: 'Venues'),
          ],
        ),
      ],
    );
  }
}

class _QuickAccessItem extends StatelessWidget {
  final IconData icon;
  final String label;

const _QuickAccessItem({required this.icon, required this.label});

@override
Widget build(BuildContext context) {
return Column(
children: <Widget>[
Container(
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: _primaryColor.withOpacity(0.1),
borderRadius: BorderRadius.circular(12),
),
child: Icon(icon, color: _primaryColor, size: 30),
),
const SizedBox(height: 6),
Text(label, style: const TextStyle(fontSize: 12, color: Colors.black87)),
],
);
}
}