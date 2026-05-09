import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String id;
  final String customerName;
  final String customerAddress;
  final List<Map<String, dynamic>> products;
  final double total;
  final String status; // pending, accepted, cancelled
  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.customerName,
    required this.customerAddress,
    required this.products,
    required this.total,
    required this.status,
    required this.createdAt,
  });

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      id: map['id'] ?? '',
      customerName: map['customerName'] ?? '',
      customerAddress: map['customerAddress'] ?? '',
      products: List<Map<String, dynamic>>.from(map['items'] ?? map['products'] ?? []),
      total: (map['total'] ?? 0).toDouble(),
      status: map['status'] ?? 'pending',

      // ✅ يتعامل مع Timestamp و String معاً
      createdAt: map['createdAt'] is Timestamp
          ? (map['createdAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customerName': customerName,
      'customerAddress': customerAddress,
      'products': products,
      'total': total,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}