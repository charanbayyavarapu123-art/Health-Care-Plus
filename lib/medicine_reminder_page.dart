import 'package:flutter/material.dart';

class MedicineReminderPage extends StatelessWidget {
  const MedicineReminderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("Medicine Reminder"),
        backgroundColor: const Color(0xFF1E40AF),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: const [

            ReminderCard(
              icon: Icons.medication_outlined,
              color: Colors.blue,
              title: "Today's Medicines",
              subtitle: "See medicines due today",
            ),

            ReminderCard(
              icon: Icons.add_circle_outline,
              color: Colors.green,
              title: "Add Medicine",
              subtitle: "Add dose & timing",
            ),

            ReminderCard(
              icon: Icons.notifications_none,
              color: Colors.orange,
              title: "Reminders",
              subtitle: "View active alerts",
            ),

            ReminderCard(
              icon: Icons.calendar_month,
              color: Colors.purple,
              title: "Calendar",
              subtitle: "Medicine schedule",
            ),

            ReminderCard(
              icon: Icons.history,
              color: Colors.indigo,
              title: "Medicine History",
              subtitle: "Track taken doses",
            ),

            ReminderCard(
              icon: Icons.inventory_2_outlined,
              color: Colors.green,
              title: "Refill Reminder",
              subtitle: "Refill alerts",
            ),

            ReminderCard(
              icon: Icons.family_restroom,
              color: Colors.blue,
              title: "Family Alerts",
              subtitle: "Manage family meds",
            ),

            ReminderCard(
              icon: Icons.favorite,
              color: Colors.red,
              title: "Health Tips",
              subtitle: "Medication advice",
            ),

            ReminderCard(
              icon: Icons.description_outlined,
              color: Colors.green,
              title: "Medication Reports",
              subtitle: "Generate reports",
            ),
          ],
        ),
      ),
    );
  }
}

class ReminderCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  const ReminderCard({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 36),
          const SizedBox(height: 8),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}