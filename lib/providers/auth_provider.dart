import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  String? _token;
  bool _isLoading = false;

  User? get user => _user;
  String? get token => _token;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _token != null && _user != null;

  final ApiService _apiService = ApiService();

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token');
    if (_token != null && _token!.startsWith('mock_token_')) {
      // Mock token - recreate user from token
      _apiService.setToken(_token!);
      if (_token == 'mock_token_123') {
        _user = User(
          id: 1,
          name: 'Admin User',
          email: 'admin@kasir.com',
          role: 'admin',
          storeId: 1,
          isActive: true,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
      } else if (_token == 'mock_token_456') {
        _user = User(
          id: 2,
          name: 'Kasir User',
          email: 'kasir@kasir.com',
          role: 'kasir',
          storeId: 1,
          isActive: true,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
      }
    } else if (_token != null) {
      // Real token - try to get user from API
      _apiService.setToken(_token!);
      try {
        _user = await _apiService.getMe();
      } catch (e) {
        // Token invalid, logout
        await logout();
      }
    }
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // Mock login for testing - remove this when backend is available
    await Future.delayed(const Duration(seconds: 1)); // Simulate API call

    if (email == 'admin@kasir.com' && password == 'password') {
      _token = 'mock_token_123';
      _user = User(
        id: 1,
        name: 'Admin User',
        email: email,
        role: 'admin',
        storeId: 1,
        isActive: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      _apiService.setToken(_token!);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', _token!);

      _isLoading = false;
      notifyListeners();
      return true;
    } else if (email == 'kasir@kasir.com' && password == 'password') {
      _token = 'mock_token_456';
      _user = User(
        id: 2,
        name: 'Kasir User',
        email: email,
        role: 'kasir',
        storeId: 1,
        isActive: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      _apiService.setToken(_token!);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', _token!);

      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;

    // Uncomment below when backend is available
    /*
    try {
      final response = await _apiService.login(email, password);
      _token = response['token'];
      _user = User.fromJson(response['user']);

      _apiService.setToken(_token!);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', _token!);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
    */
  }

  Future<void> logout() async {
    _token = null;
    _user = null;
    _apiService.setToken('');

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');

    notifyListeners();
  }
}