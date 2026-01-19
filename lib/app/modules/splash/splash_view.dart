import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'splash_controller.dart';

class SplashView extends StatelessWidget { // لا حاجة لـ GetView هنا
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    // الحل: نقوم بإنشاء وتشغيل الـ Controller يدويًا لضمان عمله
    Get.put(SplashController());

    return Scaffold(
      backgroundColor: Colors.teal,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.book_rounded, size: 100, color: Colors.white),
            const SizedBox(height: 20),
            Text(
              'app_title'.tr,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
