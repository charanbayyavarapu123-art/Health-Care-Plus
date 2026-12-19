import 'package:flutter/material.dart';

class RemindersPage extends StatelessWidget {
  const RemindersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Reminders & Alerts"),
        backgroundColor: const Color(0xFF1E40AF),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [

          ReminderTile(
            icon: Icons.medication,
            color: Colors.blue,
            title: "Morning Medicine",
            subtitle: "08:00 AM - Paracetamol",
          ),

          ReminderTile(
            icon: Icons.medication_outlined,
            color: Colors.green,
            title: "Afternoon Medicine",
            subtitle: "01:00 PM - Vitamin Tablet",
          ),

          ReminderTile(
            icon: Icons.nightlight_round,
            color: Colors.purple,
            title: "Night Medicine",
            subtitle: "09:00 PM - Blood Pressure Tablet",
          ),

          ReminderTile(
            icon: Icons.calendar_month,
            color: Colors.orange,
            title: "Doctor Appointment",
            subtitle: "Tomorrow at 10:30 AM",
          ),

          ReminderTile(
            icon: Icons.science,
            color: Colors.red,
            title: "Lab Test Reminder",
            subtitle: "Blood Test on Friday",
          ),

          ReminderTile(
            icon: Icons.inventory_2,
            color: Colors.teal,
            title: "Medicine Refill",
            subtitle: "Refill due in 3 days",
          ),
        ],
      ),
    );
  }
}

class ReminderTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  const ReminderTile({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.15),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}