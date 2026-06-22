import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/product.model.dart';
import '../../data/product.repository.dart';

// ══════════════════════════════════════════════════════════════════════════════
// PROVIDERS DE LECTURE (recherche produits)
// ══════════════════════════════════════════════════════════════════════════════

/// StateProvider : stocke le mot-clé de recherche saisi par l'utilisateur.
/// Peut être modifié de l'extérieur (lecture + écriture).
final searchKeywordProvider = StateProvider<String>((ref) => '');

/// Provider : retourne la liste filtrée selon le keyword.
/// Réactif : se recalcule dès que searchKeywordProvider change.
final searchProductProvider = Provider<List<Product>>((ref) {
  final keyword = ref.watch(searchKeywordProvider);
  final repo = ref.read(productRepositoryProvider);
  return repo.searchProducts(keyword);
});

/// Provider : retourne tous les produits sans filtre.
final allProductsProvider = Provider<List<Product>>((ref) {
  return ref.read(productRepositoryProvider).getAllProducts();
});

// ══════════════════════════════════════════════════════════════════════════════
// CART NOTIFIER (panier)
// ══════════════════════════════════════════════════════════════════════════════

/// State du panier : Set de Product (pas de doublons)
class CartNotifier extends Notifier<Set<Product>> {
  @override
  Set<Product> build() => {};

  /// Ajouter un produit au panier
  void addProduct(Product product) {
    state = {...state, product};
  }

  /// Supprimer un produit du panier
  void removeProduct(Product product) {
    state = state.where((p) => p != product).toSet();
  }

  /// Vider le panier
  void clearCart() {
    state = {};
  }

  /// Sélectionner / désélectionner un produit dans le panier
  void toggleSelect(Product product) {
    state = state.map((p) {
      if (p == product) return p.copyWith(selected: !p.selected);
      return p;
    }).toSet();
  }

  /// Supprimer tous les produits sélectionnés
  void removeSelected() {
    state = state.where((p) => !p.selected).toSet();
  }

  /// Modifier la quantité d'un produit dans le panier
  void updateQuantity(Product product, int delta) {
    state = state.map((p) {
      if (p == product) {
        final newQty = (p.quantity + delta).clamp(1, 99);
        return p.copyWith(quantity: newQty);
      }
      return p;
    }).toSet();
  }
}

final cartProvider = NotifierProvider<CartNotifier, Set<Product>>(
  CartNotifier.new,
);

// ══════════════════════════════════════════════════════════════════════════════
// PROVIDERS CALCULÉS (dérivés du panier)
// ══════════════════════════════════════════════════════════════════════════════

/// Nombre total de produits dans le panier
final cartCountProvider = Provider<int>((ref) {
  return ref.watch(cartProvider).length;
});

/// Montant total du panier
final totalAmountProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  double total = 0;
  for (final p in cart) {
    total += p.price * p.quantity;
  }
  return total;
});

/// Indique si un produit est déjà dans le panier
final isInCartProvider = Provider.family<bool, Product>((ref, product) {
  return ref.watch(cartProvider).contains(product);
});
