import 'package:flutter/material.dart';
import 'medicine_reminder_page.dart';
import 'medical_records_page.dart';
import 'reminders_page.dart';
import 'profile_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Dashboard"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Hello, John",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text("How can we help you today?"),

            const SizedBox(height: 20),

            const Text(
              "Hospital Services",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                ServiceCard(
                  icon: Icons.search,
                  title: "Search Doctor",
                  color: Colors.blue,
                ),
                ServiceCard(
                  icon: Icons.calendar_month,
                  title: "Book Appointment",
                  color: Colors.green,
                ),
                ServiceCard(
                  icon: Icons.apartment,
                  title: "Departments",
                  color: Colors.purple,
                ),
                ServiceCard(
                  icon: Icons.medication,
                  title: "Pharmacy",
                  color: Colors.red,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MedicalRecordsPage(),
                      ),
                    );
                  },
                  child: const ServiceCard(
                    icon: Icons.folder_copy,
                    title: "Medical Records",
                    color: Colors.orange,
                  ),
                ),
                ServiceCard(
                  icon: Icons.science,
                  title: "Lab Reports",
                  color: Colors.blue,
                ),
                ServiceCard(
                  icon: Icons.receipt_long,
                  title: "Billing",
                  color: Colors.deepOrange,
                ),
                ServiceCard(
                  icon: Icons.emergency,
                  title: "Ambulance",
                  color: Colors.red,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfilePage(),
                      ),
                    );
                  },
                  child: const ServiceCard(
                    icon: Icons.person_outline,
                    title: "Profile",
                    color: Colors.teal,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              "Medicine Reminder",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                ServiceCard(
                  icon: Icons.medication_outlined,
                  title: "Today's Medicines",
                  color: Colors.blue,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MedicineReminderPage(),
                      ),
                    );
                  },
                  child: ServiceCard(
                    icon: Icons.add_circle_outline,
                    title: "Add Medicine",
                    color: Colors.green,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RemindersPage(),
                      ),
                    );
                  },
                  child: const ServiceCard(
                    icon: Icons.notifications_none,
                    title: "Reminders",
                    color: Colors.orange,
                  ),
                ),
                ServiceCard(
                  icon: Icons.calendar_today,
                  title: "Calendar",
                  color: Colors.purple,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const ServiceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: color,
            size: 35,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}