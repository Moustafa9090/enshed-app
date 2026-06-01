import 'package:enshed/feature/Presentation/screens/baher_list_screen.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class SpalshScreen extends StatefulWidget {
  const SpalshScreen({super.key});

  @override
  State<SpalshScreen> createState() => _SpalshScreenState();
}

class _SpalshScreenState extends State<SpalshScreen> {
  @override
  void initState() {
    super.initState();
    // ننتقل للشاشة الرئيسية بعد 3 ثوانٍ مثلاً
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => BaherListScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple, // اختار لون يليق بالإنشاد
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // لو عندك صورة لوجو حطها هنا، لو مفيش نستخدم أيقونة مؤقتاً
            const Icon(
              Icons.music_note_rounded,
              size: 100,
              color: Colors.white,
            ),
            const SizedBox(height: 20),
            const Text(
              "تطبيق الإنشاد والبحور",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            // أنيميشن بسيط للتحميل
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
