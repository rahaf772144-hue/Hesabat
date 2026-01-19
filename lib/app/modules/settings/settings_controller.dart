import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';

class SettingsController extends GetxController {
  var selectedImagePath = ''.obs;

  void pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      selectedImagePath.value = image.path;
      Get.snackbar('success'.tr, 'image_changed_successfully'.tr, snackPosition: SnackPosition.BOTTOM);
    } else {
      Get.snackbar('alert'.tr, 'no_image_selected'.tr, snackPosition: SnackPosition.BOTTOM);
    }
  }

  // دالة لتغيير لغة التطبيق
  void changeLanguage(String langCode) {
    Locale locale = Locale(langCode);
    Get.updateLocale(locale);
  }
}
