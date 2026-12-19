import 'package:flutter/material.dart';
import 'myprofile.dart';
import 'changepwd.dart' as change_password;
import 'settings.dart';
import 'help.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    this.email,
    this.onMyProfile,
    this.onChangePassword,
    this.onSettings,
    this.onHelpAndSupport,
    this.onLogout,
  });

  final String? email;
  final void Function(String?)? onMyProfile;
  final VoidCallback? onChangePassword;
  final VoidCallback? onSettings;
  final VoidCallback? onHelpAndSupport;
  final VoidCallback? onLogout;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 34,
                child: Text('S', style: TextStyle(fontSize: 28)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Sejal',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text('Admin'),
                    const SizedBox(height: 4),
                    Text(
                      email?.isNotEmpty == true
                          ? email!
                          : 'Email not available',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          const Divider(),
          _ProfileMenuItem(
            icon: Icons.person_outline,
            title: 'My Profile',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MyProfilePage(
                    name: 'Sejal',
                    email: email ?? 'Email not available',
                    adminDetails: 'Admin',
                    onLogout: onLogout ?? () {},
                  ),
                ),
              );
            },
          ),
          _ProfileMenuItem(
            icon: Icons.lock_outline,
            title: 'Change Password',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => change_password.ChangePasswordPage(
                    onChangePassword: (currentPassword, newPassword) async {
                      // Call your authentication service here to verify and update the password.
                    },
                  ),
                ),
              );
            },
          ),
          _ProfileMenuItem(
            icon: Icons.settings_outlined,
            title: 'Settings',
            onTap:
                onSettings ??
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SettingsPage()),
                  );
                },
          ),
          _ProfileMenuItem(
            icon: Icons.help_outline,
            title: 'Help and Support',
            onTap:
                onHelpAndSupport ??
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const HelpSupportPage()),
                  );
                },
          ),
          _ProfileMenuItem(
            icon: Icons.logout,
            title: 'Logout',
            onTap: onLogout,
          ),
        ],
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  const _ProfileMenuItem({required this.icon, required this.title, this.onTap});

  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
