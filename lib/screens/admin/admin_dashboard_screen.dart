import 'package:flutter/material.dart';
import 'product_management_screen.dart';
import 'category_management_screen.dart';
import 'manufacturer_management_screen.dart';
import 'attribute_management_screen.dart';
import 'stock_management_screen.dart';
import 'discount_management_screen.dart';
import 'user_management_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar color (optional, match card color)
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        backgroundColor: const Color(0xFF3F8188),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.9,
          children: [
            // Buttons for navigation to each management screen
            _dashboardCard(context, "Products", const ProductManagementScreen()),
            _dashboardCard(context, "Categories", const CategoryManagementScreen()),
            _dashboardCard(context, "Manufacturers", const ManufacturerManagementScreen()),
            _dashboardCard(context, "Attributes", const AttributeManagementScreen()),
            _dashboardCard(context, "Stock", const StockManagementScreen()),
            _dashboardCard(context, "Discounts", const DiscountManagementScreen()),
            _dashboardCard(context, "Users", const UserManagementScreen()),
          ],
        ),
      ),
    );
  }

  Widget _dashboardCard(BuildContext context, String title, Widget screen) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => screen),
      ),
      child: Card(
        color: const Color(0xFF3F8188), // Set all cards to the desired color
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), // optional: rounded corners
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white, // Text color white for contrast
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
