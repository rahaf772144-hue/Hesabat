import 'package:get/get.dart';
import '../modules/home/home_view.dart';
import '../modules/clients/clients_view.dart';
import '../modules/settings/settings_view.dart';
import '../modules/settings/settings_controller.dart';
import '../modules/splash/splash_view.dart';
import '../modules/splash/splash_controller.dart';
import '../modules/transaction/transaction_view.dart'; // <-- تم إضافة هذا السطر

class AppPages {
  static const INITIAL = '/splash';
  static const HOME = '/home';

  static final routes = [
    GetPage(
      name: INITIAL,
      page: () => const SplashView(),
      binding: BindingsBuilder(() { Get.lazyPut<SplashController>(() => SplashController()); }),
    ),
    GetPage(name: HOME, page: () => const HomeView()),
    GetPage(name: '/clients', page: () => const ClientsView()),

    // --- المسار الجديد ---
    GetPage( // <-- تم إضافة هذا الجزء
      name: '/transaction/add',
      page: () => const TransactionView(),
      transition: Transition.downToUp, // تأثير انتقال جميل
    ),
    // ---------------------

    GetPage(
      name: '/settings',
      page: () => const SettingsView(),
      binding: BindingsBuilder(() { Get.lazyPut<SettingsController>(() => SettingsController()); }),
    ),
  ];
}
