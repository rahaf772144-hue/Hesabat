import 'package:flutter/material.dart';
import 'package:get/get.dart';
// استيراد الحزمة الجديدة
import 'package:another_carousel_pro/another_carousel_pro.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // قائمة مسارات الصور كما هي
    final List<String> imgList = ['assets/images/slider1.jpg', 'assets/images/slider2.jpg'];

    return Scaffold(
      appBar: AppBar(title: Text('home'.tr)),
      drawer: const AppDrawer(),
      body: ListView(
        children: [
          const SizedBox(height: 20),

          // --- السلايدر الجديد ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SizedBox(
              height: 180.0,
              width: double.infinity,
              child: ClipRRect( // استخدام ClipRRect لإضافة حواف دائرية
                borderRadius: BorderRadius.circular(12.0),
                child: AnotherCarousel(
                  images: imgList.map((path) => AssetImage(path)).toList(),
                  dotSize: 5.0,
                  dotSpacing: 15.0,
                  dotColor: Colors.white70,
                  indicatorBgPadding: 5.0,
                  dotBgColor: Colors.transparent, // جعل خلفية النقاط شفافة
                  boxFit: BoxFit.cover,
                  autoplay: true,
                ),
              ),
            ),
          ),
          // --- نهاية السلايدر الجديد ---

          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text('account_summary'.tr, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Expanded(child: SummaryCard(title: 'total_debts'.tr, value: "١٥٠٠ ريال", icon: Icons.arrow_downward, color: Colors.red)),
                const SizedBox(width: 12),
                Expanded(child: SummaryCard(title: 'collected_amounts'.tr, value: "٤٥٠٠ ريال", icon: Icons.arrow_upward, color: Colors.green)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text('latest_transactions'.tr, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          ),
          ListTile(leading: const CircleAvatar(child: Text("ع")), title: Text("${'تسوق'.tr} 1"), subtitle: Text('new_payment'.tr), trailing: const Text("+ ٢٠٠ ريال", style: TextStyle(color: Colors.green))),
          ListTile(leading: const CircleAvatar(child: Text("خ")), title: Text("${'مأكولات'.tr} 2"), subtitle: Text('new_debt'.tr), trailing: const Text("- ٥٠ ريال", style: TextStyle(color: Colors.red))),
        ],
      ),
    );
  }
}

// باقي الكود (AppDrawer, SummaryCard) يبقى كما هو بدون تغيير
// ...
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const UserAccountsDrawerHeader(
            accountName: Text("رهف الحميدي ", style: TextStyle(fontWeight: FontWeight.bold)),
            accountEmail: Text("Rahaf@email.com"),
            currentAccountPicture: CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.person, size: 45, color: Colors.teal)),
            decoration: BoxDecoration(image: DecorationImage(fit: BoxFit.cover, image: AssetImage('assets/images/profile_bg.jpg'))),
          ),
          ListTile(leading: const Icon(Icons.home_outlined), title: Text('home'.tr), onTap: () => Get.back()),
          ListTile(leading: const Icon(Icons.people_alt_outlined), title: Text('clients'.tr), onTap: () { Get.back(); Get.toNamed('/clients'); }),
          const Divider(height: 1),
          ListTile(leading: const Icon(Icons.settings_outlined), title: Text('settings'.tr), onTap: () { Get.back(); Get.toNamed('/settings'); }),
        ],
      ),
    );
  }
}

class SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  const SummaryCard({super.key, required this.title, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: Colors.black54, fontSize: 14)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Icon(icon, color: color),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
