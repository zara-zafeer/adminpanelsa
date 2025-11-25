import 'package:flutter/material.dart';
import 'screens/admin/admin_login_screen.dart';

import 'screens/admin/product_management_screen.dart'; // Example

void main() {
  runApp(const AdminPanelApp());
}

class AdminPanelApp extends StatelessWidget {
  const AdminPanelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Admin Panel',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/admin-login',
      routes: {
        '/admin-login': (context) => const AdminLoginScreen(),
        '/dashboard': (context) => const ProductManagementScreen(),

      },
    );
  }
}
