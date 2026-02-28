import 'package:flutter/material.dart';

enum DrawerItem { home, profile, settings, notifications, help, about }

class AppDrawer extends StatelessWidget {
  final DrawerItem currentItem;
  final void Function(DrawerItem) onItemSelected;

  const AppDrawer({
    super.key,
    required this.currentItem,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    Widget tile({
      required DrawerItem item,
      required IconData icon,
      required String label,
    }) {
      final selected = item == currentItem;
      return ListTile(
        leading: Icon(icon),
        title: Text(label),
        selected: selected,
        selectedTileColor: cs.primaryContainer.withOpacity(0.6),
        onTap: () {
          Navigator.pop(context); // close drawer before navigate :contentReference[oaicite:9]{index=9}
          onItemSelected(item);
        },
      );
    }

    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [cs.primary, cs.tertiary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            accountName: const Text(
              'John Doe',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: const Text('john.doe@example.com'),
            currentAccountPicture: const CircleAvatar(
              child: Icon(Icons.person),
            ),
          ),
          tile(item: DrawerItem.home, icon: Icons.home_outlined, label: 'Home'),
          tile(item: DrawerItem.profile, icon: Icons.person_outline, label: 'Profile'),
          tile(item: DrawerItem.settings, icon: Icons.settings_outlined, label: 'Settings'),
          tile(
              item: DrawerItem.notifications,
              icon: Icons.notifications_outlined,
              label: 'Notifications'),
          const Divider(),
          tile(item: DrawerItem.help, icon: Icons.help_outline, label: 'Help'),
          tile(item: DrawerItem.about, icon: Icons.info_outline, label: 'About'),
          const Spacer(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () async {
              final ok = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Logout?'),
                  content: const Text('Are you sure you want to logout?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('Cancel'),
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: Colors.red),
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text('Logout'),
                    ),
                  ],
                ),
              );

              if (ok == true && context.mounted) {
                Navigator.pop(context); // close drawer
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Logged out successfully')),
                );
              }
            },
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}