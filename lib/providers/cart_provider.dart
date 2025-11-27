import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  double get subtotal => _items.fold(0, (sum, item) => sum + item.total);

  double get tax => subtotal * 0.1; // 10% tax

  double get total => subtotal + tax;

  void addProduct(Product product) {
    final existingIndex = _items.indexWhere((item) => item.product.id == product.id);
    if (existingIndex != -1) {
      _items[existingIndex] = _items[existingIndex].copyWith(
        quantity: _items[existingIndex].quantity + 1,
      );
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void updateQuantity(int index, int quantity) {
    if (quantity <= 0) {
      removeItem(index);
    } else {
      _items[index] = _items[index].copyWith(quantity: quantity);
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  Map<String, dynamic> toTransactionData(int userId, int storeId) {
    return {
      'store_id': storeId,
      'user_id': userId,
      'subtotal': subtotal,
      'discount_total': 0.0, // for now
      'tax_total': tax,
      'total': total,
      'paid_amount': total, // assume paid full
      'change_amount': 0.0,
      'payment_method': 'tunai',
      'status': 'paid',
      'items': _items.map((item) => {
        'product_id': item.product.id,
        'qty': item.quantity,
        'unit_price': item.product.priceSell,
        'discount': item.discount,
        'line_total': item.total,
      }).toList(),
    };
  }
}