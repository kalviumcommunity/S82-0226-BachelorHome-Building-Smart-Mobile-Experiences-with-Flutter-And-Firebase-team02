import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OwnerDashboardPage extends StatelessWidget {
  const OwnerDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Owner Dashboard"),
        actions: [
            IconButton(
                icon: const Icon(Icons.logout),
                onPressed: () => context.go('/login'),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
            // Add property flow
        },
        child: const Icon(Icons.add),
      ),
      body: const Center(
        child: Text("Welcome Owner! Your properties will be listed here."),
      ),
    );
  }
}
