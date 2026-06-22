import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/product.model.dart';

// ── Couche Data : repository avec données statiques ──────────────────────────
class ProductRepository {
  final List<Product> _products = [
    const Product(
      id: 1,
      name: 'Computer',
      price: 1299.99,
      quantity: 10,
      photo: 'assets/images/computer.png',
    ),
    const Product(
      id: 2,
      name: 'Printer',
      price: 249.99,
      quantity: 5,
      photo: 'assets/images/printer.png',
    ),
    const Product(
      id: 3,
      name: 'Smartphone',
      price: 799.99,
      quantity: 20,
      photo: 'assets/images/smartphone.png',
    ),
    const Product(
      id: 4,
      name: 'Tablet',
      price: 499.99,
      quantity: 8,
      photo: 'assets/images/tablet.png',
    ),
    const Product(
      id: 5,
      name: 'Headphones',
      price: 149.99,
      quantity: 15,
      photo: 'assets/images/headphones.png',
    ),
  ];

  List<Product> getAllProducts() => List.unmodifiable(_products);

  List<Product> searchProducts(String keyword) {
    if (keyword.isEmpty) return getAllProducts();
    final result = _products.where(
      (p) => p.name.toLowerCase().contains(keyword.toLowerCase()),
    );
    return result.toList();
  }
}

// ── Provider du repository ────────────────────────────────────────────────────
final productRepositoryProvider = Provider<ProductRepository>(
  (ref) => ProductRepository(),
);
