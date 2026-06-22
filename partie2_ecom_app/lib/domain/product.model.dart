// ── Couche Domaine : entité Product ──────────────────────────────────────────
class Product {
  final int id;
  final String name;
  final double price;
  final int quantity;
  final String photo;
  final bool selected;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
    required this.photo,
    this.selected = false,
  });

  // copyWith : modifie un ou plusieurs champs sans toucher les autres
  // (objet immutable — bonne pratique)
  Product copyWith({
    int? id,
    String? name,
    double? price,
    int? quantity,
    String? photo,
    bool? selected,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      photo: photo ?? this.photo,
      selected: selected ?? this.selected,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Product(id: $id, name: $name, price: $price)';
}
