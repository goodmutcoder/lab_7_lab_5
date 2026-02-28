import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import 'notifications_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DrawerItem _current = DrawerItem.home;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titleFor(_current)),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      drawer: AppDrawer(
        currentItem: _current,
        onItemSelected: (item) => setState(() => _current = item),
      ),
      body: _pageFor(_current),
    );
  }

  String _titleFor(DrawerItem item) {
    switch (item) {
      case DrawerItem.home:
        return 'Home';
      case DrawerItem.profile:
        return 'Profile';
      case DrawerItem.settings:
        return 'Settings';
      case DrawerItem.notifications:
        return 'Notifications';
      case DrawerItem.help:
        return 'Help';
      case DrawerItem.about:
        return 'About';
    }
  }

  Widget _pageFor(DrawerItem item) {
    switch (item) {
      case DrawerItem.home:
        return const _Centered(icon: Icons.home, text: 'Welcome! Use the ☰ menu.');
      case DrawerItem.profile:
        return const ProfileScreen();
      case DrawerItem.settings:
        return const SettingsScreen();
      case DrawerItem.notifications:
        return const NotificationsScreen();
      case DrawerItem.help:
        return const _Centered(icon: Icons.help, text: 'Help page');
      case DrawerItem.about:
        return const _Centered(icon: Icons.info, text: 'About page');
    }
  }
}

class _Centered extends StatelessWidget {
  final IconData icon;
  final String text;

  const _Centered({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 80),
          const SizedBox(height: 12),
          Text(text),
        ],
      ),
    );
  }
}