import 'package:flutter/material.dart';
import '../models/customer.dart';
import '../services/api_service.dart';

class CustomerProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Customer> _customers = [];
  bool _isLoading = false;

  List<Customer> get customers => _customers;
  bool get isLoading => _isLoading;

  Future<void> loadCustomers({int page = 1, String? search}) async {
    _isLoading = true;
    notifyListeners();

    // Mock data for testing - remove when backend is available
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate API call

    _customers = [
      Customer(
        id: 1,
        name: 'John Doe',
        phone: '+6281234567890',
        email: 'john@example.com',
        points: 150,
        notes: 'Regular customer',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      Customer(
        id: 2,
        name: 'Jane Smith',
        phone: '+6289876543210',
        email: 'jane@example.com',
        points: 200,
        notes: 'VIP customer',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      Customer(
        id: 3,
        name: 'Bob Johnson',
        phone: '+628555666777',
        points: 50,
        notes: 'New customer',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    ];

    // Filter by search if provided
    if (search != null && search.isNotEmpty) {
      _customers = _customers.where((customer) =>
          customer.name.toLowerCase().contains(search.toLowerCase()) ||
          (customer.phone?.contains(search) ?? false) ||
          (customer.email?.toLowerCase().contains(search.toLowerCase()) ?? false)).toList();
    }

    _isLoading = false;
    notifyListeners();

    // Uncomment below when backend is available
    /*
    try {
      _customers = await _apiService.getCustomers(page: page, search: search);
    } catch (e) {
      _customers = [];
    }

    _isLoading = false;
    notifyListeners();
    */
  }

  Future<bool> createCustomer(Map<String, dynamic> customerData) async {
    try {
      final customer = await _apiService.createCustomer(customerData);
      _customers.add(customer);
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateCustomer(int id, Map<String, dynamic> customerData) async {
    try {
      final customer = await _apiService.updateCustomer(id, customerData);
      final index = _customers.indexWhere((c) => c.id == id);
      if (index != -1) {
        _customers[index] = customer;
        notifyListeners();
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteCustomer(int id) async {
    try {
      await _apiService.deleteCustomer(id);
      _customers.removeWhere((c) => c.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }
}