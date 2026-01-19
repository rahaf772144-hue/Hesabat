import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TransactionView extends StatelessWidget {
  const TransactionView({super.key});

  @override
  Widget build(BuildContext context) {
    // يمكن لاحقًا إضافة Controller لإدارة الحالة
    final TextEditingController amountController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("إضافة معاملة جديدة"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // حقل إدخال المبلغ
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "المبلغ",
                hintText: "مثال: 150.50",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.attach_money),
              ),
            ),
            const SizedBox(height: 20),

            // حقل إدخال الوصف
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: "الوصف (اختياري)",
                hintText: "مثال: دفعة من حساب الشهر الماضي",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
            ),
            const SizedBox(height: 30),

            // زر الحفظ
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: const Text("حفظ المعاملة"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                textStyle: const TextStyle(fontSize: 18, fontFamily: 'Cairo'),
              ),
              onPressed: () {
                // منطق الحفظ هنا
                final amount = amountController.text;
                final description = descriptionController.text;

                if (amount.isNotEmpty) {
                  // في تطبيق حقيقي، ستقوم بحفظ هذه البيانات في قاعدة البيانات
                  print("المبلغ: $amount, الوصف: $description");

                  // إغلاق الصفحة الحالية
                  Get.back();

                  // عرض رسالة نجاح
                  Get.snackbar(
                    "تم بنجاح",
                    "تم حفظ المعاملة بمبلغ: $amount",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.green,
                    colorText: Colors.white,
                  );
                } else {
                  // عرض رسالة خطأ إذا كان حقل المبلغ فارغًا
                  Get.snackbar(
                    "خطأ",
                    "الرجاء إدخال المبلغ",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
