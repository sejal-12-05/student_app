import 'package:flutter/material.dart';

class MyProfilePage extends StatelessWidget {
  const MyProfilePage({
    super.key,
    required this.name,
    required this.email,
    required this.adminDetails,
    required this.onLogout,
    this.onContact,
  });

  final String name;
  final String email;
  final String adminDetails;
  final VoidCallback onLogout;
  final VoidCallback? onContact;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 12),
          CircleAvatar(
            radius: 48,
            child: Text(
              name.isNotEmpty ? name[0].toUpperCase() : '?',
              style: const TextStyle(fontSize: 36),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(name, style: Theme.of(context).textTheme.headlineSmall),
          ),
          Center(child: Text(email)),
          const SizedBox(height: 28),
          Card(
            child: ListTile(
              leading: const Icon(Icons.admin_panel_settings_outlined),
              title: const Text('Admin details'),
              subtitle: Text(adminDetails),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.contact_support_outlined),
              title: const Text('Contact : 9876543210'),
              trailing: const Icon(Icons.chevron_right),
              onTap: onContact,
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {
              onLogout();
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            icon: const Icon(Icons.logout),
            label: const Text('Log out'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}
