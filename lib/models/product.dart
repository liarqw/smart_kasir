class Product {
  final int id;
  final String sku;
  final String? barcode;
  final String name;
  final String? description;
  final int categoryId;
  final double priceSell;
  final double priceBuy;
  final double? cost;
  final int stock;
  final int stockMin;
  final String? imageUrl;
  final int storeId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Product({
    required this.id,
    required this.sku,
    this.barcode,
    required this.name,
    this.description,
    required this.categoryId,
    required this.priceSell,
    required this.priceBuy,
    this.cost,
    required this.stock,
    required this.stockMin,
    this.imageUrl,
    required this.storeId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      sku: json['sku'],
      barcode: json['barcode'],
      name: json['name'],
      description: json['description'],
      categoryId: json['category_id'],
      priceSell: double.parse(json['price_sell'].toString()),
      priceBuy: double.parse(json['price_buy'].toString()),
      cost: json['cost'] != null ? double.parse(json['cost'].toString()) : null,
      stock: json['stock'],
      stockMin: json['stock_min'],
      imageUrl: json['image_url'],
      storeId: json['store_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sku': sku,
      'barcode': barcode,
      'name': name,
      'description': description,
      'category_id': categoryId,
      'price_sell': priceSell,
      'price_buy': priceBuy,
      'cost': cost,
      'stock': stock,
      'stock_min': stockMin,
      'image_url': imageUrl,
      'store_id': storeId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}