import 'product.dart';

class CartItem {
  final Product product;
  int quantity;
  double discount; // per item

  CartItem({
    required this.product,
    this.quantity = 1,
    this.discount = 0.0,
  });

  double get total => (product.priceSell - discount) * quantity;

  CartItem copyWith({
    Product? product,
    int? quantity,
    double? discount,
  }) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      discount: discount ?? this.discount,
    );
  }
}