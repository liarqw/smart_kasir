import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/models.dart';

class ApiService {
  static const String baseUrl = 'https://api.smartkasir.com'; // Replace with actual URL

  String? _token;

  void setToken(String token) {
    _token = token;
  }

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        if (_token != null) 'Authorization': 'Bearer $_token',
      };

  Future<Map<String, dynamic>> _get(String endpoint) async {
    final response = await http.get(
      Uri.parse('$baseUrl$endpoint'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> _post(String endpoint, Map<String, dynamic> body) async {
    final response = await http.post(
      Uri.parse('$baseUrl$endpoint'),
      headers: _headers,
      body: jsonEncode(body),
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> _put(String endpoint, Map<String, dynamic> body) async {
    final response = await http.put(
      Uri.parse('$baseUrl$endpoint'),
      headers: _headers,
      body: jsonEncode(body),
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> _delete(String endpoint) async {
    final response = await http.delete(
      Uri.parse('$baseUrl$endpoint'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw Exception('API Error: ${response.statusCode} - ${response.body}');
    }
  }

  // Auth
  Future<Map<String, dynamic>> login(String email, String password) async {
    return await _post('/auth/login', {'email': email, 'password': password});
  }

  Future<void> logout() async {
    await _post('/auth/logout', {});
  }

  Future<User> getMe() async {
    final data = await _get('/auth/me');
    return User.fromJson(data['user']);
  }

  // Products
  Future<List<Product>> getProducts({int page = 1, String? search}) async {
    final query = {'page': page.toString()};
    if (search != null) query['search'] = search;
    final uri = Uri.parse('$baseUrl/products').replace(queryParameters: query);
    final response = await http.get(uri, headers: _headers);
    final data = _handleResponse(response);
    return (data['data'] as List).map((json) => Product.fromJson(json)).toList();
  }

  Future<Product> getProduct(int id) async {
    final data = await _get('/products/$id');
    return Product.fromJson(data['product']);
  }

  Future<Product> createProduct(Map<String, dynamic> productData) async {
    final data = await _post('/products', productData);
    return Product.fromJson(data['product']);
  }

  Future<Product> updateProduct(int id, Map<String, dynamic> productData) async {
    final data = await _put('/products/$id', productData);
    return Product.fromJson(data['product']);
  }

  Future<void> deleteProduct(int id) async {
    await _delete('/products/$id');
  }

  // Transactions
  Future<Map<String, dynamic>> createTransaction(Map<String, dynamic> transactionData) async {
    return await _post('/transactions', transactionData);
  }

  Future<List<Transaction>> getTransactions({int page = 1, DateTime? startDate, DateTime? endDate}) async {
    final query = {'page': page.toString()};
    if (startDate != null) query['start_date'] = startDate.toIso8601String().split('T')[0];
    if (endDate != null) query['end_date'] = endDate.toIso8601String().split('T')[0];
    final uri = Uri.parse('$baseUrl/transactions').replace(queryParameters: query);
    final response = await http.get(uri, headers: _headers);
    final data = _handleResponse(response);
    return (data['data'] as List).map((json) => Transaction.fromJson(json)).toList();
  }

  Future<Transaction> getTransaction(int id) async {
    final data = await _get('/transactions/$id');
    return Transaction.fromJson(data['transaction']);
  }

  Future<void> voidTransaction(int id, String reason) async {
    await _post('/transactions/$id/void', {'reason': reason});
  }

  // Reports
  Future<Map<String, dynamic>> getSalesReport(DateTime startDate, DateTime endDate) async {
    final query = {
      'start_date': startDate.toIso8601String().split('T')[0],
      'end_date': endDate.toIso8601String().split('T')[0],
    };
    final uri = Uri.parse('$baseUrl/reports/sales').replace(queryParameters: query);
    final response = await http.get(uri, headers: _headers);
    return _handleResponse(response);
  }

  // Customers
  Future<List<Customer>> getCustomers({int page = 1, String? search}) async {
    final query = {'page': page.toString()};
    if (search != null) query['search'] = search;
    final uri = Uri.parse('$baseUrl/customers').replace(queryParameters: query);
    final response = await http.get(uri, headers: _headers);
    final data = _handleResponse(response);
    return (data['data'] as List).map((json) => Customer.fromJson(json)).toList();
  }

  Future<Customer> getCustomer(int id) async {
    final data = await _get('/customers/$id');
    return Customer.fromJson(data['customer']);
  }

  Future<Customer> createCustomer(Map<String, dynamic> customerData) async {
    final data = await _post('/customers', customerData);
    return Customer.fromJson(data['customer']);
  }

  Future<Customer> updateCustomer(int id, Map<String, dynamic> customerData) async {
    final data = await _put('/customers/$id', customerData);
    return Customer.fromJson(data['customer']);
  }

  Future<void> deleteCustomer(int id) async {
    await _delete('/customers/$id');
  }
}