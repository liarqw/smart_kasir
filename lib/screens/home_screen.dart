import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.user;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Kasir'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authProvider.logout();
              if (context.mounted) {
                Navigator.of(context).pushReplacementNamed('/login');
              }
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Welcome, ${user?.name ?? 'User'}'),
            Text('Role: ${user?.role ?? 'Unknown'}'),
            const SizedBox(height: 20),
            ..._getRoleBasedButtons(context, user?.role ?? ''),
          ],
        ),
      ),
    );
  }

  List<Widget> _getRoleBasedButtons(BuildContext context, String role) {
    final buttons = <Widget>[];

    // POS for kasir and above
    if (['kasir', 'admin', 'owner'].contains(role)) {
      buttons.add(
        ElevatedButton(
          onPressed: () => Navigator.of(context).pushNamed('/pos'),
          child: const Text('Point of Sale'),
        ),
      );
      buttons.add(const SizedBox(height: 10));

      // Customer management for kasir and above
      buttons.add(
        ElevatedButton(
          onPressed: () => Navigator.of(context).pushNamed('/customers'),
          child: const Text('Manage Customers'),
        ),
      );
      buttons.add(const SizedBox(height: 10));
    }

    // Product management for admin and above
    if (['admin', 'owner'].contains(role)) {
      buttons.add(
        ElevatedButton(
          onPressed: () => Navigator.of(context).pushNamed('/products'),
          child: const Text('Manage Products'),
        ),
      );
      buttons.add(const SizedBox(height: 10));
    }

    // Reports for admin and owner
    if (['admin', 'owner'].contains(role)) {
      buttons.add(
        ElevatedButton(
          onPressed: () => Navigator.of(context).pushNamed('/reports'),
          child: const Text('Reports'),
        ),
      );
      buttons.add(const SizedBox(height: 10));
    }

    // Inventory for gudang and above
    if (['gudang', 'admin', 'owner'].contains(role)) {
      buttons.add(
        ElevatedButton(
          onPressed: () => Navigator.of(context).pushNamed('/inventory'),
          child: const Text('Inventory Management'),
        ),
      );
      buttons.add(const SizedBox(height: 10));
    }

    return buttons;
  }
}