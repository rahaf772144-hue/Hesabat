import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';
import 'app/translations/app_translations.dart'; // <-- 1. استيراد ملف الترجمة

void main() {
  runApp(
    GetMaterialApp(
      title: "دفتر الحسابات",
      debugShowCheckedModeBanner: false,

      translations: AppTranslations(), // <-- 2. إضافة الترجمات
      locale: Get.deviceLocale,         // <-- 3. تحديد لغة الجهاز كلغة ابتدائية
      fallbackLocale: const Locale('en'), // اللغة الاحتياطية في حال عدم دعم لغة الجهاز

      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Cairo',
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 1,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
    ),
  );
}
