import 'package:get/get.dart';
import '../../routes/app_pages.dart';

class SplashController extends GetxController {
  @override
  void onReady() { // استخدام onReady أفضل من onInit للمهام التي تتضمن التنقل
    super.onReady();
    loadAndNavigate();
  }

  void loadAndNavigate() async {
    // تأخير لمدة 3 ثوانٍ
    await Future.delayed(const Duration(seconds: 3));
    // الانتقال للشاشة الرئيسية مع حذف شاشة السبلاش من سجل التنقل
    Get.offNamed(AppPages.HOME);
  }
}
