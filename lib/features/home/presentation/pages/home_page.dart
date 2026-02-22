import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:slay_queen/core/storage/auth_storage.dart';
import 'package:slay_queen/core/widget/app_navigation_header.dart';
import 'package:slay_queen/core/widget/app_tabs.dart';
import 'package:slay_queen/core/widget/app_stat.dart';
import 'package:slay_queen/core/widget/app_card.dart';
import 'package:slay_queen/injection_container.dart' as di;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AuthStorage _authStorage = di.sl<AuthStorage>();

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Apakah Anda yakin ingin keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () async {
              // Clear auth state
              await _authStorage.clearAuthState();

              // Close dialog
              if (mounted) Navigator.pop(context);

              // Navigate to register page and remove all previous routes
              if (mounted) context.go('/register');
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: AppBar(
        backgroundColor: const Color(0xffF5F6FA),
        elevation: 0,
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.red),
            onPressed: _showLogoutDialog,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderProfileWidget(),
              const SizedBox(height: 20),
              const FilterTabs(),
              const SizedBox(height: 20),
              const StatsRowWidget(),
              const SizedBox(height: 30),
              const Text(
                "Tasks",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  children: [
                    TaskCardWidget(
                      title: "Create a sales summary",
                      subtitle: "left 2 days",
                      tag: "Regular",
                      gradient: LinearGradient(
                        colors: [Color(0xffFDCB82), Color(0xffF79D65)],
                      ),
                    ),
                    SizedBox(height: 15),
                    TaskCardWidget(
                      title: "Sell 19 servings of crab",
                      subtitle: "left 10 days • 15/19",
                      tag: "Selling",
                      gradient: LinearGradient(
                        colors: [Color(0xffFF7E7E), Color(0xffFF4E6A)],
                      ),
                    ),
                    SizedBox(height: 15),
                    TaskCardWidget(
                      title: "Sell 17 servings of carbonara",
                      subtitle: "left 11 days • 17",
                      tag: "Competition",
                      gradient: LinearGradient(
                        colors: [Color(0xff4FACFE), Color(0xff00F2FE)],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
