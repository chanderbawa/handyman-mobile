import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/job_provider.dart';
import 'post_job_screen.dart';
import 'my_jobs_screen.dart';

class HomeownerHome extends StatefulWidget {
  const HomeownerHome({super.key});

  @override
  State<HomeownerHome> createState() => _HomeownerHomeState();
}

class _HomeownerHomeState extends State<HomeownerHome> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const PostJobScreen(),
    const MyJobsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('HandyMan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authProvider.logout();
              if (!context.mounted) return;
              // Navigation will be handled by auth state change
            },
          ),
        ],
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            selectedIcon: Icon(Icons.add_circle),
            label: 'Post Job',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_alt_outlined),
            selectedIcon: Icon(Icons.list_alt),
            label: 'My Jobs',
          ),
        ],
      ),
    );
  }
}
