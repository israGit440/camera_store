import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'order_status_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CartScreen extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;

  const CartScreen({
    super.key,
    required this.cartItems,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final total = widget.cartItems.fold(0, (sum, item) => sum + (item['price'] as int));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.navyDark,
        title: const Text("سلة المشتريات", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: widget.cartItems.isEmpty
          ? const Center(
        child: Text("السلة فارغة 🛒",
            style: TextStyle(fontSize: 18, color: Colors.grey)),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final item = widget.cartItems[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        'assets/images/${item['imageUrl'] ?? ''}', // ✅ imageUrl
                        width: 50, height: 50, fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                        const Icon(Icons.camera_alt, color: AppColors.blueMid),
                      ),
                    ),
                    title: Text(item['name'],
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${item['price']} ر.س',
                        style: const TextStyle(color: AppColors.blueDeep)),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          widget.cartItems.removeAt(index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5))
              ],
              borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("الإجمالي:",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("$total ر.س",
                        style: const TextStyle(
                            fontSize: 18,
                            color: AppColors.blueDeep,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    // ✅ يحفظ الطلب في Firestore
                    onPressed: () async {
                      try {
                        final uid = FirebaseAuth.instance.currentUser?.uid;
                        final userDoc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
                        final userData = userDoc.data() ?? {};
                        await FirebaseFirestore.instance.collection('orders').add({
                          'userId': FirebaseAuth.instance.currentUser?.uid,
                          'userEmail': FirebaseAuth.instance.currentUser?.email,
                          'customerName': userData['name'] ?? '',
                          'customerAddress': userData['address'] ?? '',
                          'customerPhone': userData['phone'] ?? '',
                          'items': widget.cartItems.map((item) => {
                            'name': item['name'],
                            'price': item['price'],
                            'imageUrl': item['imageUrl'],
                          }).toList(),
                          'total': total,
                          'status': 'pending',
                          'createdAt': DateTime.now(),
                        });

                        // تفريغ السلة
                        setState(() {
                          widget.cartItems.clear();
                        });

                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("✅ تم تأكيد طلبك بنجاح!"),
                              backgroundColor: Colors.green,
                            ),
                          );
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) => const OrderStatusScreen(),
                          ));
                        }
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("حدث خطأ، حاولي مرة أخرى"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blueDeep,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                    ),
                    child: const Text("تأكيد الطلب",
                        style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}