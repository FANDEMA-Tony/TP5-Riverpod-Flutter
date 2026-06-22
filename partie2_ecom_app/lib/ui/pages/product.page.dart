import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/providers/product.providers.dart';
import '../../domain/product.model.dart';
import 'cart.page.dart';

class ProductPage extends ConsumerWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Liste filtrée (réactive au mot-clé)
    final products = ref.watch(searchProductProvider);
    final cartCount = ref.watch(cartCountProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: const Text('Catalogue Produits'),
        actions: [
          // Icône panier avec badge
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CartPage()),
                ),
              ),
              if (cartCount > 0)
                Positioned(
                  top: 4,
                  right: 4,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '$cartCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ── Barre de recherche ────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Rechercher un produit...',
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 0,
                          horizontal: 12,
                        ),
                      ),
                      onChanged: (value) {
                        // Met à jour le StateProvider → searchProductProvider
                        // se recalcule automatiquement
                        ref.read(searchKeywordProvider.notifier).state = value;
                      },
                      onSubmitted: (value) {
                        ref.read(searchKeywordProvider.notifier).state = value;
                      },
                    ),
                  ),
                ],
              ),
            ),

            // ── Liste des produits ────────────────────────────────────────
            Expanded(
              child: products.isEmpty
                  ? const Center(
                      child: Text(
                        'Aucun produit trouvé',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    )
                  : ListView.separated(
                      itemCount: products.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return _ProductItem(product: product);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Widget item produit ───────────────────────────────────────────────────────
class _ProductItem extends ConsumerWidget {
  final Product product;
  const _ProductItem({required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inCart = ref.watch(isInCartProvider(product));

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            // ── Photo produit ─────────────────────────────────────────────
            ClipRoundedRect(
              child: _ProductImage(photo: product.photo, name: product.name),
            ),
            const VerticalDivider(width: 16, thickness: 1),

            // ── Infos produit ─────────────────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${product.price.toStringAsFixed(2)} MAD',
                    style: TextStyle(
                      color: Colors.indigo[700],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Qté : ${product.quantity}',
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            ),

            // ── Bouton Add / Remove ───────────────────────────────────────
            TextButton.icon(
              onPressed: () {
                if (inCart) {
                  ref.read(cartProvider.notifier).removeProduct(product);
                } else {
                  ref.read(cartProvider.notifier).addProduct(product);
                }
              },
              icon: Icon(
                inCart ? Icons.remove_shopping_cart : Icons.add_shopping_cart,
                size: 18,
              ),
              label: Text(inCart ? 'Retirer' : 'Ajouter'),
              style: TextButton.styleFrom(
                foregroundColor: inCart ? Colors.red : Colors.indigo,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Helper widgets ────────────────────────────────────────────────────────────
class ClipRoundedRect extends StatelessWidget {
  final Widget child;
  const ClipRoundedRect({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: child,
    );
  }
}

class _ProductImage extends StatelessWidget {
  final String photo;
  final String name;
  const _ProductImage({required this.photo, required this.name});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      height: 70,
      child: Image.network(
        // On utilise des placeholders d'images publics car pas d'assets réels
        _getPlaceholderUrl(name),
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          color: Colors.indigo[50],
          child: Icon(Icons.devices, size: 40, color: Colors.indigo[200]),
        ),
      ),
    );
  }

  String _getPlaceholderUrl(String name) {
    final colors = {
      'Computer': 'indigo',
      'Printer': 'teal',
      'Smartphone': 'purple',
      'Tablet': 'blue',
      'Headphones': 'cyan',
    };
    final color = colors[name] ?? 'grey';
    return 'https://via.placeholder.com/70x70/$color/ffffff?text=${Uri.encodeComponent(name[0])}';
  }
}
