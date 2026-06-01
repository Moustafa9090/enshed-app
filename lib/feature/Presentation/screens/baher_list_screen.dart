import 'package:enshed/feature/Presentation/widgets/baher_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/poem/poem_bloc.dart';
import '../bloc/poem/poem_event.dart';
import 'poem_list_screen.dart';
import 'ward_screen.dart'; // 🌟 استدعاء شاشة الورد
import 'farsh_screen.dart'; // 🌟 استدعاء شاشة فرش القصائد

class BaherListScreen extends StatelessWidget {
  BaherListScreen({super.key});

  // 🎯 دمجنا كل العناصر في قائمة واحدة منظمة عشان الـ GridView يعرضهم كلهم بالترتيب الصح
  final List<Map<String, String>> menuItems = [
    {"name": "الورد", "type": "ward", "path": ""},
    {"name": "فرش القصائد", "type": "farsh", "path": ""},
    {"name": "البحر الاول", "type": "baher", "path": "assets/data/sea_1.json"},
    {"name": "البحر الثاني", "type": "baher", "path": "assets/data/sea_2.json"},
    {"name": "البحر الثالث", "type": "baher", "path": "assets/data/sea_3.json"},
    {"name": "البحر الرابع", "type": "baher", "path": "assets/data/sea_4.json"},
    {"name": "البحر الخامس", "type": "baher", "path": "assets/data/sea_5.json"},
    {"name": "البحر السادس", "type": "baher", "path": "assets/data/sea_6.json"},
    {"name": "البحر السابع", "type": "baher", "path": "assets/data/sea_7.json"},
    {"name": "البحر الثامن", "type": "baher", "path": "assets/data/sea_8.json"},
    {"name": "البحر التاسع", "type": "baher", "path": "assets/data/sea_9.json"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFF0F0F1A,
      ), // خلفية داكنة فخمة تليق بالأبليكيشن
      appBar: AppBar(
        title: const Text(
          "بحور الإنشاد والفرش",
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: menuItems.length, // 🌟 الآن هيعرض الـ 11 عنصر كاملين
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 5.0,
          ),
          itemBuilder: (context, index) {
            final item = menuItems[index];

            return GestureDetector(
              onTap: () {
                // 🛠️ الفحص الذكي لنوع الكارد المكبوس عليه للتوجيه المظبوط:
                if (item["type"] == "ward") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const WardScreen()),
                  );
                } else if (item["type"] == "farsh") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FarshScreen(),
                    ),
                  );
                } else {
                  // التصفح الطبيعي والآمن للبحور الـ 9
                  context.read<PoemBloc>().add(
                    GetPoemsByBaherEvent(item["name"]!, item["path"]!),
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          PoemListScreen(baherName: item["name"]!),
                    ),
                  );
                }
              },
              child: BaherCardWidget(
                title: item["name"]!,
                path: item["path"]!,
                isStaticCard:
                    item["type"] != "baher", // تفعيل خاصية الكارد الثابت
              ),
            );
          },
        ),
      ),
    );
  }
}
