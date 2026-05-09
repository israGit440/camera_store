import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/database_service.dart';
import '../services/excel.dart';
import '../services/firestore.dart';
import '../screens/edit_prodact.dart';
import '../screens/orders_screen.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  List<ProductModel> _products = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  void _loadProducts() async {
    setState(() => _isLoading = true);
    final products = await DatabaseService.getProducts();
    setState(() {
      _products = products;
      _isLoading = false;
    });
  }

  void _uploadExcel() async {
    setState(() => _isLoading = true);

    final products = await ExcelService.pickAndReadExcel();

    if (products == null || products.isEmpty) {
      setState(() => _isLoading = false);
      return;
    }

    for (final product in products) {
      DatabaseService.insertProduct(product);
    }

    await FirestoreService.uploadProducts(products);

    _loadProducts();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم رفع المنتجات بنجاح ✅'),
          backgroundColor: Color(0xFF1A3D63),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.only(top: 50, left: 16, right: 16, bottom: 600),
        ),
      );
    }
  }

  void _deleteProduct(ProductModel product) async {
    await DatabaseService.deleteProduct(product.id);
    await FirestoreService.deleteProduct(product.id);
    _loadProducts();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم حذف المنتج ✅'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.only(top: 50, left: 16, right: 16, bottom: 600),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FAFD),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1931),
        title: const Text(
          'المنتجات',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _uploadExcel,
            icon: const Icon(Icons.upload_file, color: Colors.white),
            tooltip: 'رفع Excel',
          ),
          IconButton(
            onPressed: () async {
              final db = await DatabaseService.database;
              await db.delete('products');
              _loadProducts();
            },
            icon: const Icon(Icons.delete_forever, color: Colors.red),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF0A1931),
        selectedItemColor: const Color(0xFF4A7FA7),
        unselectedItemColor: Colors.white54,
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const OrdersScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt_rounded),
            label: 'المنتجات',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'الطلبات',
          ),
        ],
      ),

      body: _isLoading
          ? const Center(
        child: CircularProgressIndicator(color: Color(0xFF1A3D63)),
      )
          : _products.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inventory_2_outlined,
                size: 80, color: Color(0xFFB3CFE5)),
            SizedBox(height: 16),
            Text(
              'لا توجد منتجات',
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF1A3D63),
              ),
            ),
            SizedBox(height: 8),
            Text(
              'اضغط على أيقونة الرفع لإضافة منتجات',
              style: TextStyle(color: Color(0xFF4A7FA7)),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final product = _products[index];
          return _buildProductCard(product);
        },
      ),
    );
  }

  Widget _buildProductCard(ProductModel product) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1A3D63).withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // الصورة
            Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                color: const Color(0xFFB3CFE5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: product.imageUrl.isNotEmpty
                    ? Image.asset(
                  'assets/images/${product.imageUrl}',
                  fit: BoxFit.cover,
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
            const SizedBox(width: 12),
            // البيانات
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0A1931),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.brand,
                    style: const TextStyle(color: Color(0xFF4A7FA7)),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        '${product.price} ر.س',
                        style: const TextStyle(
                          color: Color(0xFF1A3D63),
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'الكمية: ${product.quantity}',
                        style: const TextStyle(
                          color: Color(0xFF4A7FA7),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFB3CFE5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      product.category,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF1A3D63),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // أزرار التعديل والحذف
            Column(
              children: [
                IconButton(
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditProductScreen(product: product),
                      ),
                    );
                    _loadProducts();
                  },
                  icon: const Icon(Icons.edit, color: Color(0xFF1A3D63)),
                ),
                IconButton(
                  onPressed: () => _showDeleteDialog(product),
                  icon: const Icon(Icons.delete, color: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(ProductModel product) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('حذف المنتج'),
        content: Text('هل تريد حذف ${product.name}؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _deleteProduct(product);
            },
            child: const Text('حذف', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}