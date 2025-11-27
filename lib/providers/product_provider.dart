import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  Future<void> loadProducts({int page = 1, String? search}) async {
    _isLoading = true;
    notifyListeners();

    // Mock data for testing - remove when backend is available
    await Future.delayed(const Duration(seconds: 1)); // Simulate API call

    _products = [
      Product(
        id: 1,
        sku: 'PRD001',
        name: 'Nasi Goreng',
        categoryId: 1,
        priceSell: 15000,
        priceBuy: 10000,
        stock: 50,
        stockMin: 10,
        storeId: 1,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      Product(
        id: 2,
        sku: 'PRD002',
        name: 'Ayam Bakar',
        categoryId: 1,
        priceSell: 25000,
        priceBuy: 18000,
        stock: 30,
        stockMin: 5,
        storeId: 1,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      Product(
        id: 3,
        sku: 'PRD003',
        name: 'Es Teh',
        categoryId: 2,
        priceSell: 5000,
        priceBuy: 2000,
        stock: 100,
        stockMin: 20,
        storeId: 1,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      Product(
        id: 4,
        sku: 'PRD004',
        name: 'Bakso',
        categoryId: 1,
        priceSell: 12000,
        priceBuy: 8000,
        stock: 25,
        stockMin: 8,
        storeId: 1,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    ];

    // Filter by search if provided
    if (search != null && search.isNotEmpty) {
      _products = _products.where((product) =>
          product.name.toLowerCase().contains(search.toLowerCase()) ||
          product.sku.toLowerCase().contains(search.toLowerCase())).toList();
    }

    _isLoading = false;
    notifyListeners();

    // Uncomment below when backend is available
    /*
    try {
      _products = await _apiService.getProducts(page: page, search: search);
    } catch (e) {
      // Handle error
      _products = [];
    }

    _isLoading = false;
    notifyListeners();
    */
  }

  Future<bool> createProduct(Map<String, dynamic> productData) async {
    try {
      final product = await _apiService.createProduct(productData);
      _products.add(product);
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateProduct(int id, Map<String, dynamic> productData) async {
    try {
      final product = await _apiService.updateProduct(id, productData);
      final index = _products.indexWhere((p) => p.id == id);
      if (index != -1) {
        _products[index] = product;
        notifyListeners();
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteProduct(int id) async {
    try {
      await _apiService.deleteProduct(id);
      _products.removeWhere((p) => p.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }
}