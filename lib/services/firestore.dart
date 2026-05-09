import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class FirestoreService {
  static final _db = FirebaseFirestore.instance;
  static const _productsCollection = 'products';

  // رفع منتج
  static Future<void> uploadProduct(ProductModel product) async {
    await _db
        .collection(_productsCollection)
        .doc(product.id)
        .set(product.toMap());
  }

  // رفع قائمة منتجات (من Excel)
  static Future<void> uploadProducts(List<ProductModel> products) async {
    final batch = _db.batch();
    for (final product in products) {
      final ref = _db
          .collection(_productsCollection)
          .doc(product.id);
      batch.set(ref, product.toMap());
    }
    await batch.commit();
  }

  // جلب كل المنتجات
  static Stream<List<ProductModel>> getProducts() {
    return _db
        .collection(_productsCollection)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => ProductModel.fromMap(doc.data()))
        .toList());
  }

  // تعديل منتج
  static Future<void> updateProduct(ProductModel product) async {
    await _db
        .collection(_productsCollection)
        .doc(product.id)
        .update(product.toMap());
  }

  // حذف منتج
  static Future<void> deleteProduct(String id) async {
    await _db
        .collection(_productsCollection)
        .doc(id)
        .delete();
  }
}