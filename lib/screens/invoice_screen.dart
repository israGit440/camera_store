import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/order_model.dart';
import 'package:flutter/services.dart';
class InvoiceScreen extends StatelessWidget {
  final OrderModel order;
  const InvoiceScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FAFD),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1931),
        title: const Text(
          'الفاتورة',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // هيدر الفاتورة
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0A1931),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Icon(Icons.camera_alt_rounded,
                      color: Colors.white, size: 40),
                  const SizedBox(height: 8),
                  const Text(
                    'LensHub',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'متجر الكاميرات',
                    style: TextStyle(color: Color(0xFF4A7FA7)),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'فاتورة رقم: ${order.id.substring(0, 8)}',
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // بيانات العميل
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'بيانات العميل',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0A1931),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.person_outline,
                          color: Color(0xFF4A7FA7), size: 18),
                      const SizedBox(width: 8),
                      Text(order.customerName),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          color: Color(0xFF4A7FA7), size: 18),
                      const SizedBox(width: 8),
                      Text(order.customerAddress),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.access_time,
                          color: Color(0xFF4A7FA7), size: 18),
                      const SizedBox(width: 8),
                      Text(
                        '${order.createdAt.day}/${order.createdAt.month}/${order.createdAt.year}',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // المنتجات
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'المنتجات',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0A1931),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Divider(color: Color(0xFFB3CFE5)),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: order.products.length,
                    itemBuilder: (context, index) {
                      final p = order.products[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                '${p['name']} × ${p['quantity'] ?? 1}',
                                style: const TextStyle(
                                    color: Color(0xFF0A1931)),
                              ),
                            ),
                            Text(
                              '${p['price']} ر.س',
                              style: const TextStyle(
                                color: Color(0xFF1A3D63),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const Divider(color: Color(0xFFB3CFE5)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'الإجمالي:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFF0A1931),
                        ),
                      ),
                      Text(
                        '${order.total} ر.س',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Color(0xFF1A3D63),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // زر طباعة PDF
            SizedBox(
              width: double.infinity,
              height: 55,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0A1931), Color(0xFF1A3D63)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ElevatedButton.icon(
                  onPressed: () => _printInvoice(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  icon: const Icon(Icons.print, color: Colors.white),
                  label: const Text(
                    'طباعة الفاتورة',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _printInvoice(BuildContext context) async {
    final fontData = await rootBundle.load('fonts/Cairo-Regular.ttf');
    final arabicFont = pw.Font.ttf(fontData);

    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Directionality(
            textDirection: pw.TextDirection.rtl,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Center(
                  child: pw.Text(
                    'متجر الكاميرات - LensHub',
                    style: pw.TextStyle(
                      font: arabicFont,
                      fontSize: 24,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),
                pw.SizedBox(height: 8),
                pw.Center(
                  child: pw.Text(
                    'فاتورة رقم: ${order.id.substring(0, 8)}',
                    style: pw.TextStyle(font: arabicFont),
                  ),
                ),
                pw.Divider(),
                pw.Text('العميل: ${order.customerName}',
                    style: pw.TextStyle(font: arabicFont)),
                pw.Text('العنوان: ${order.customerAddress}',
                    style: pw.TextStyle(font: arabicFont)),
                pw.Text(
                  'التاريخ: ${order.createdAt.day}/${order.createdAt.month}/${order.createdAt.year}',
                  style: pw.TextStyle(font: arabicFont),
                ),
                pw.Divider(),
                pw.SizedBox(height: 8),
                ...order.products.map(
                      (p) => pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text('${p['price']} ر.س',
                          style: pw.TextStyle(font: arabicFont)),
                      pw.Text('${p['name']} × ${p['quantity'] ?? 1}',
                          style: pw.TextStyle(font: arabicFont)),
                    ],
                  ),
                ),
                pw.Divider(),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text('${order.total} ر.س',
                        style: pw.TextStyle(
                            font: arabicFont,
                            fontWeight: pw.FontWeight.bold)),
                    pw.Text('الإجمالي:',
                        style: pw.TextStyle(
                            font: arabicFont,
                            fontWeight: pw.FontWeight.bold)),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }
}