// import 'package:flutter/material.dart';
// import 'app_colors.dart';
// import 'profile_screen.dart';
// import 'cart_screen.dart';
// import 'product_details_screen.dart'; // استيراد صفحة التفاصيل الذكية
// import 'order_status_screen.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//
//   final List<Map<String, dynamic>> cartItems =  [];
//   // قائمة الكاميرات بصورك الأربعة التي أضفتِها
//   final List<Map<String, dynamic>> cameras = const [
//     {"name": "Canon EOS R50","brand":"Canon", "price": 2500,"quantity":10,"category":"كاميرا", "image": "assets/images/canon_r50.jpg"},
//     {"name": "Canon EOS R8","brand":"Canon", "price": 3200,"quantity":7,"category":"كاميرا", "image": "assets/images/canon_r8.jpg"},
//     {"name": "Sony Alpha A7 III","brand":"Sony", "price": 4500,"quantity":5,"category":"كاميرا", "image": "assets/images/sony_a7.jpg"},
//     {"name": "Sony Alpha ZV-E10","brand":"Sony", "price": 1800,"quantity":12,"category":"كاميرا", "image": "assets/images/sony_zve10.png"},
//     {"name": "Nikon Z30","brand":"Nikon", "price": 2100,"quantity":8,"category":"كاميرا", "image": "assets/images/nikon_z30.jpg"},
//     {"name": "Nikon D3500","brand":"Nikon", "price": 1500,"quantity":15,"category":"كاميرا", "image": "assets/images/nikon_d3500.jpg"},
//     {"name": "Fujifilm X-T30","brand":"Fujifilm", "price": 3800,"quantity":4,"category":"كاميرا", "image": "assets/images/fujifilm_xt30.jpg"},
//     {"name": "Canon EF 50mm Lens","brand":"Canon", "price": 800,"quantity":20,"category":"عدسة", "image": "assets/images/canon_lens.jpg"},
//     {"name": "Sony FE 85mm Lens","brand":"Sony", "price": 1200,"quantity":10,"category":"عدسة", "image": "assets/images/sony_lens.jpg"},
//     {"name": "Nikon 35mm Lens","brand":"Nikon", "price": 950,"quantity":8,"category":"عدسة", "image": "assets/images/nikon_lens.jpg"},
//     {"name": "Godox Flash V860","brand":"Godox", "price": 600,"quantity":15,"category":"فلاش", "image": "assets/images/godox_flash.jpg"},
//     {"name": "Joby GorillaPod","brand":"Joby", "price": 250,"quantity":15,"category":"ستاند", "image": "assets/images/joby_stand.jpg"},
//     {"name": "Canon Camera Bag","brand":"Canon", "price": 180,"quantity":30,"category":"حقيبة", "image": "assets/images/canon_bag.jpg"},
//     {"name": "Sony Battery NP-FZ100","brand":"Sony", "price": 120,"quantity":50,"category":"بطارية", "image": "assets/images/sony_battery.png"},
//     {"name": "SanDisk 128GB SD Card","brand":"SanDisk", "price": 95,"quantity":40,"category":"بطارية", "image": "assets/images/sandisk_sd.jpg"},
//   ];
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.navyDark,
//         elevation: 0,
//         title: const Text("متجر الكاميرات",
//             style: TextStyle(color: Colors.white, fontFamily: 'SerifDisplay')),
//         centerTitle: true,
//         // أيقونة البروفايل
//         leading: IconButton(
//           icon: const Icon(Icons.person, color: Colors.white),
//           onPressed: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
//           },
//         ),
//         // أيقونة السلة
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.local_shipping_outlined, color: Colors.white),
//             onPressed: () {
//               Navigator.push(context, MaterialPageRoute(
//                 builder: (context) => const OrderStatusScreen(),
//               ));
//             },
//           ),
//           IconButton(
//             icon: const Icon(Icons.shopping_cart, color: Colors.white),
//             onPressed: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => CartScreen(cartItems: cartItems)));
//             },
//           ),
//         ],
//       ),
//       body: GridView.builder(
//         padding: const EdgeInsets.all(15),
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           childAspectRatio: 0.7,
//           crossAxisSpacing: 15,
//           mainAxisSpacing: 15,
//         ),
//         itemCount: cameras.length,
//         itemBuilder: (context, index) {
//           return GestureDetector(
//             // عند الضغط على أي مكان في الكارد، يفتح صفحة التفاصيل
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => ProductDetailsScreen(product: cameras[index]),
//                 ),
//               );
//             },
//             child: Container(
//               width: 179,
//               height: 179,
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: 10,
//                     spreadRadius: 2,
//                   )
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // صورة الكاميرا
//
//
//                   Container(
//                     width: 150,
//                     height: 150,
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFB3CFE5),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(12),
//                       child: cameras[index]['image'].isNotEmpty
//                           ? Image.asset(
//                         '${cameras[index]['image']}',
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) =>
//                         const Icon(
//                           Icons.camera_alt_rounded,
//                           color: Color(0xFF1A3D63),
//                         ),
//                       )
//                           : const Icon(
//                         Icons.camera_alt_rounded,
//                         color: Color(0xFF1A3D63),
//                       ),
//                     ),
//                   ),
//
//
//                   // Expanded(
//                   //   child: ClipRRect(
//                   //     borderRadius: BorderRadius.circular(15),
//                   //     child: Image.asset(
//                   //       cameras[index]['image']!,
//                   //       fit: BoxFit.cover,
//                   //       width: double.infinity,
//                   //     ),
//                   //   ),
//                   // ),
//                   const SizedBox(height: 10),
//                   // اسم الكاميرا
//                   Text(
//                     cameras[index]['name']!,
//                     style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0A1931)),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//
//                   Text(
//                     cameras[index]['brand'],
//                     style: const TextStyle(color: Color(0xFF4A7FA7)),
//                   ),
//                   // السعر
//                   Row(
//                     children: [
//                       Text(
//                         '${cameras[index]['price']}ر.س',
//                         style: const TextStyle(
//                           color: Color(0xFF1A3D63),
//                           fontWeight: FontWeight.bold,
//                           fontSize: 13,
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       Text(
//                         'الكمية: ${cameras[index]['quantity']}',
//                         style: const TextStyle(
//                           color: Color(0xFF4A7FA7),
//                           fontSize: 13,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 4),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 8, vertical: 2),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFB3CFE5),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Text(
//                       cameras[index]['category'],
//                       style: const TextStyle(
//                         fontSize: 12,
//                         color: Color(0xFF1A3D63),
//                       ),
//                     ),
//                   ),
//
//                   // زر الإضافة السريع
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: IconButton(
//                       icon: const Icon(Icons.add_circle, color: AppColors.blueMid, size: 28),
//                       onPressed: () {
//                         setState(() {
//                           cartItems.add(cameras[index]);
//                         });
//                         // إظهار رسالة عند الإضافة للسلة
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text("تمت إضافة ${cameras[index]['name']} للسلة"),
//                             backgroundColor: AppColors.blueDeep,
//                             duration: const Duration(seconds: 1),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'app_colors.dart';
import 'profile_screen.dart';
import 'cart_screen.dart';
import 'product_details_screen.dart';
import 'order_status_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> cartItems = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.navyDark,
        elevation: 0,
        title: const Text(
          "متجر الكاميرات",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.person, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.local_shipping_outlined, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const OrderStatusScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CartScreen(cartItems: cartItems),
                ),
              );
            },
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('products').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.navyDark),
            );
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                'لا توجد منتجات',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          final cameras = snapshot.data!.docs.map((doc) {
            return doc.data() as Map<String, dynamic>;
          }).toList();

          return GridView.builder(
            padding: const EdgeInsets.all(15),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 0.85,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: cameras.length,
            itemBuilder: (context, index) {
              final camera = cameras[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailsScreen(product: camera),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // صورة المنتج
                      Container(
                        width: double.infinity,
                        height: 200,
                        decoration: BoxDecoration(
                          color: const Color(0xFFB3CFE5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: camera['imageUrl'] != null &&
                              camera['imageUrl'].isNotEmpty
                              ? Image.asset(
                            'assets/images/${camera['imageUrl']}',
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.camera_alt_rounded,
                              color: Color(0xFF1A3D63),
                            ),
                          )
                              : const Icon(
                            Icons.camera_alt_rounded,
                            color: Color(0xFF1A3D63),
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // اسم المنتج
                      Text(
                        camera['name'] ?? '',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Color(0xFF0A1931),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      Text(
                        camera['brand'] ?? '',
                        style: const TextStyle(color: Color(0xFF4A7FA7)),
                      ),

                      // السعر والكمية
                      Row(
                        children: [
                          Text(
                            '${camera['price']}ر.س',
                            style: const TextStyle(
                              color: Color(0xFF1A3D63),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'الكمية: ${camera['quantity']}',
                            style: const TextStyle(
                              color: Color(0xFF4A7FA7),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 4),

                      // الفئة
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFB3CFE5),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          camera['category'] ?? '',
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF1A3D63),
                          ),
                        ),
                      ),

                      // زر الإضافة
                      Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          icon: const Icon(
                            Icons.add_circle,
                            color: AppColors.blueMid,
                            size: 26,
                          ),
                          onPressed: () {
                            setState(() {
                              cartItems.add(camera);
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "تمت إضافة ${camera['name']} للسلة"),
                                backgroundColor: AppColors.blueDeep,
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}