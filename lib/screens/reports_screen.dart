import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../services/api_service.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  Map<String, dynamic>? _reportData;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadReport();
  }

  Future<void> _loadReport() async {
    setState(() => _isLoading = true);

    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final apiService = ApiService();
      apiService.setToken(authProvider.token!);

      final now = DateTime.now();
      final startDate = DateTime(now.year, now.month, 1); // first day of month
      final endDate = DateTime(now.year, now.month + 1, 0); // last day of month

      _reportData = await apiService.getSalesReport(startDate, endDate);
    } catch (e) {
      // Handle error
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sales Reports'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _reportData == null
              ? const Center(child: Text('Failed to load report'))
              : Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Monthly Sales Report',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('Total Sales:'),
                                  Text('Rp ${_reportData!['total_sales'] ?? 0}'),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('Total Transactions:'),
                                  Text('${_reportData!['total_transactions'] ?? 0}'),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('Average Transaction:'),
                                  Text('Rp ${_reportData!['average_transaction'] ?? 0}'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Top Products',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Expanded(
                        child: ListView.builder(
                          itemCount: (_reportData!['top_products'] as List?)?.length ?? 0,
                          itemBuilder: (context, index) {
                            final product = _reportData!['top_products'][index];
                            return ListTile(
                              title: Text(product['name']),
                              subtitle: Text('Sold: ${product['quantity']}'),
                              trailing: Text('Rp ${product['revenue']}'),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }
}