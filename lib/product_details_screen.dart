import 'package:flutter/material.dart';
import 'app_colors.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.navyDark,
        title: Text(product['name'], style: const TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          // عرض صورة الكاميرا بشكل كبير
          // ✅ الصورة - غيري 'image' إلى 'imageUrl'
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              color: Colors.white,
              child: Image.asset(
                'assets/images/${product['imageUrl'] ?? ''}',
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.camera_alt_rounded,
                  size: 80,
                  color: Color(0xFF1A3D63),
                ),
              ),
            ),
          ),
          // تفاصيل الكاميرا
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(product['name'], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      Text('${product['price']} ر.س', style: const TextStyle(fontSize: 20, color: AppColors.blueDeep, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text("الوصف:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Text(
                    "هذه الكاميرا تعتبر من أفضل الخيارات للمصورين المحترفين، تتميز بدقة عالية وأداء ممتاز في الإضاءة المنخفضة مع نظام تركيز تلقائي سريع جداً.",
                    style: TextStyle(color: Colors.grey, height: 1.5),
                  ),
                  const Spacer(),
                  // زر الإضافة للسلة
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("تمت إضافة ${product['name']} إلى السلة")),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blueDeep,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      child: const Text("إضافة إلى السلة", style: TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
