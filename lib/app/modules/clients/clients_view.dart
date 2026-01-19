import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ClientsView extends StatelessWidget {
  const ClientsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('clients'.tr),
      ),
      body: ListView.builder(
        itemCount: 10, // عدد افتراضي للعملاء
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                child: Text('${index + 1}'),
              ),
              title: Text("${'مصروفات'.tr} ${index + 1}"),
              subtitle: Text("${'current_balance'.tr}: ... ريال"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // لاحقًا: يمكن أن ينقلك هذا إلى صفحة تفاصيل العميل
              },
            ),
          );
        },
      ),
      // --- تم تعديل هذا الزر ---
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // عند الضغط، انتقل إلى صفحة إضافة معاملة
          Get.toNamed('/transaction/add');
        },
        tooltip: 'إضافة معاملة', // نص يظهر عند الضغط المطول
        child: const Icon(Icons.add),
      ),
      // -------------------------
    );
  }
}
