import 'package:flutter/material.dart';

class MedicalRecordsPage extends StatelessWidget {
  const MedicalRecordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Medical Records"),
        backgroundColor: const Color(0xFF1E40AF),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Your Health Records",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              "View and manage your medical information",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            RecordCard(
              icon: Icons.description_outlined,
              title: "Prescriptions",
              subtitle: "View doctor prescriptions",
              color: Colors.blue,
              onTap: () {},
            ),

            const SizedBox(height: 12),

            RecordCard(
              icon: Icons.science_outlined,
              title: "Lab Reports",
              subtitle: "View laboratory test reports",
              color: Colors.green,
              onTap: () {},
            ),

            const SizedBox(height: 12),

            RecordCard(
              icon: Icons.medical_information_outlined,
              title: "Doctor Reports",
              subtitle: "View consultation reports",
              color: Colors.purple,
              onTap: () {},
            ),

            const SizedBox(height: 12),

            RecordCard(
              icon: Icons.vaccines_outlined,
              title: "Vaccination Records",
              subtitle: "View vaccination history",
              color: Colors.orange,
              onTap: () {},
            ),

            const SizedBox(height: 12),

            RecordCard(
              icon: Icons.local_hospital_outlined,
              title: "Hospital Visits",
              subtitle: "View previous hospital visits",
              color: Colors.red,
              onTap: () {},
            ),

            const SizedBox(height: 12),

            RecordCard(
              icon: Icons.folder_copy_outlined,
              title: "Documents",
              subtitle: "View uploaded health documents",
              color: Colors.teal,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class RecordCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const RecordCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),

      child: Container(
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: Colors.grey.shade300,
          ),
        ),

        child: Row(
          children: [

            Container(
              width: 55,
              height: 55,

              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),

              child: Icon(
                icon,
                color: color,
                size: 30,
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}