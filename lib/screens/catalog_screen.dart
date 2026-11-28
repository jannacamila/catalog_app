import 'package:flutter/material.dart';
import '../data/sample_products.dart';
import '../models/product.dart';
import '../widgets/product_tile.dart';
import '../widgets/product_card.dart';

class CatalogScreen extends StatelessWidget {
  final ValueChanged<Product> onProductTap;

  const CatalogScreen({
    super.key,
    required this.onProductTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: sampleProducts.length,
            itemBuilder: (context, index) {
              final product = sampleProducts[index];

              return ProductTile(
                product: product,
                onTap: () => onProductTap(product),
              );
            },
          );
        }

        final columns = constraints.maxWidth < 840 ? 2 : 3;

        return GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate:
              SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            childAspectRatio: 0.8,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: sampleProducts.length,
          itemBuilder: (context, index) {
            final product = sampleProducts[index];

            return ProductCard(
              product: product,
              onTap: () => onProductTap(product),
            );
          },
        );
      },
    );
  }
}