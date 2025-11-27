class Transaction {
  final int id;
  final String invoiceNo;
  final int storeId;
  final int userId;
  final int? customerId;
  final double subtotal;
  final double discountTotal;
  final double taxTotal;
  final double total;
  final double paidAmount;
  final double changeAmount;
  final String paymentMethod; // tunai, kartu, e-wallet, kredit
  final String status; // paid, void, refund
  final DateTime createdAt;

  Transaction({
    required this.id,
    required this.invoiceNo,
    required this.storeId,
    required this.userId,
    this.customerId,
    required this.subtotal,
    required this.discountTotal,
    required this.taxTotal,
    required this.total,
    required this.paidAmount,
    required this.changeAmount,
    required this.paymentMethod,
    required this.status,
    required this.createdAt,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      invoiceNo: json['invoice_no'],
      storeId: json['store_id'],
      userId: json['user_id'],
      customerId: json['customer_id'],
      subtotal: double.parse(json['subtotal'].toString()),
      discountTotal: double.parse(json['discount_total'].toString()),
      taxTotal: double.parse(json['tax_total'].toString()),
      total: double.parse(json['total'].toString()),
      paidAmount: double.parse(json['paid_amount'].toString()),
      changeAmount: double.parse(json['change_amount'].toString()),
      paymentMethod: json['payment_method'],
      status: json['status'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'invoice_no': invoiceNo,
      'store_id': storeId,
      'user_id': userId,
      'customer_id': customerId,
      'subtotal': subtotal,
      'discount_total': discountTotal,
      'tax_total': taxTotal,
      'total': total,
      'paid_amount': paidAmount,
      'change_amount': changeAmount,
      'payment_method': paymentMethod,
      'status': status,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

class TransactionItem {
  final int id;
  final int transactionId;
  final int productId;
  final int? variantId;
  final int qty;
  final double unitPrice;
  final double discount;
  final double lineTotal;

  TransactionItem({
    required this.id,
    required this.transactionId,
    required this.productId,
    this.variantId,
    required this.qty,
    required this.unitPrice,
    required this.discount,
    required this.lineTotal,
  });

  factory TransactionItem.fromJson(Map<String, dynamic> json) {
    return TransactionItem(
      id: json['id'],
      transactionId: json['transaction_id'],
      productId: json['product_id'],
      variantId: json['variant_id'],
      qty: json['qty'],
      unitPrice: double.parse(json['unit_price'].toString()),
      discount: double.parse(json['discount'].toString()),
      lineTotal: double.parse(json['line_total'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'transaction_id': transactionId,
      'product_id': productId,
      'variant_id': variantId,
      'qty': qty,
      'unit_price': unitPrice,
      'discount': discount,
      'line_total': lineTotal,
    };
  }
}