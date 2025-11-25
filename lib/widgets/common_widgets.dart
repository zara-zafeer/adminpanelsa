import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                product.imageUrl ?? 'assets/placeholder.png', // fallback image
                fit: BoxFit.cover,
              ),

            ),
          ),
          const SizedBox(height: 8),
          Text(
            product.name,
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Rs ${product.price}",
            style: const TextStyle(
                fontSize: 13,
                color: Colors.pink
            ),
          ),
        ],
      ),
    );
  }
}
