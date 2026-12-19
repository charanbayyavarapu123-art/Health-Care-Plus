import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Profile & Settings"),
        backgroundColor: const Color(0xFF1E40AF),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: Colors.white,
              child: const Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    child: Icon(
                      Icons.person,
                      size: 50,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "John",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    "john@email.com",
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            _buildTile(
              Icons.person_outline,
              "Edit Profile",
            ),

            _buildTile(
              Icons.lock_outline,
              "Change Password",
            ),

            _buildTile(
              Icons.notifications_none,
              "Notification Settings",
            ),

            _buildTile(
              Icons.favorite_border,
              "Health Preferences",
            ),

            _buildTile(
              Icons.language,
              "Language",
            ),

            _buildTile(
              Icons.help_outline,
              "Help & Support",
            ),

            _buildTile(
              Icons.info_outline,
              "About App",
            ),

            _buildTile(
              Icons.logout,
              "Logout",
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildTile(
      IconData icon,
      String title, {
        Color color = Colors.black,
      }) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 5,
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: color,
        ),
        title: Text(
          title,
          style: TextStyle(color: color),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
      ),
    );
  }
}