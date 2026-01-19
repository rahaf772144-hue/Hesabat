import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('settings'.tr),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 30),
              Text('change_profile_picture'.tr, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 20),
              Obx(() {
                return CircleAvatar(
                  radius: 70,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: controller.selectedImagePath.value.isEmpty
                      ? null
                      : FileImage(File(controller.selectedImagePath.value)),
                  child: controller.selectedImagePath.value.isEmpty
                      ? const Icon(Icons.person, size: 70, color: Colors.grey)
                      : null,
                );
              }),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                icon: const Icon(Icons.image_search),
                label: Text('pick_from_gallery'.tr),
                onPressed: () => controller.pickImage(),
              ),
              const Divider(height: 60, thickness: 1),
              Text('language'.tr, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => controller.changeLanguage('ar'),
                    child: Text('arabic'.tr),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: () => controller.changeLanguage('en'),
                    child: Text('english'.tr),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
