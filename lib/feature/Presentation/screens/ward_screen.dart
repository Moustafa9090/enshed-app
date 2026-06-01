// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class WardScreen extends StatefulWidget {
  const WardScreen({super.key});

  @override
  State<WardScreen> createState() => _WardScreenState();
}

class _WardScreenState extends State<WardScreen>
    with SingleTickerProviderStateMixin {
  int _counter = 0;
  int _currentAzkarIndex = 0;
  double _turns = 0.0; // للتحكم في لف السبحة

  // الـ 3 أذكار اللي إنت قولت عليهم (تقدر تعدل النصوص براحتك)
  final List<String> _azkar = [
    "أستغفر الله",
    "اللهم صلي علي سيدنا محمد عبدك ونبيك ورسولك النبي الأمي وعلي اله وصحبه وسلم تسليما بقدر عظمة ذاتك في كل وقت وحين",
    "لا إله إلا الله (سيدنا محمد رسول الله صلي الله عليه وسلم تقال مرة واحدة بعد لا إله إلا الله)",
  ];

  void _incrementCounter() {
    setState(() {
      _counter++;
      _turns += 0.05; // تلف الأيقونة حركة بسيطة مع كل ضغطة

      // أول ما يوصل 100 يدخل في الذكر اللي بعده أوتوماتيك
      if (_counter > 100) {
        _counter = 0; // تصغير العداد
        if (_currentAzkarIndex < _azkar.length - 1) {
          _currentAzkarIndex++;
        } else {
          _currentAzkarIndex = 0; // يرجع للذكر الأول لو خلص الـ 3
        }
        // تنبيه خفيف للمستخدم إنه نقل على الذكر اللي بعده
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "انتقلت إلى: ${_azkar[_currentAzkarIndex]}",
              style: const TextStyle(fontFamily: 'Cairo'),
            ),
            duration: const Duration(seconds: 5),
            backgroundColor: Colors.deepPurple,
          ),
        );
      }
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      appBar: AppBar(
        title: const Text(
          "هذا ورد الاحباب",
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "يقرأ صباحاُ و مساءاً",
                style: TextStyle(
                  color: Colors.white70,
                  fontFamily: 'Cairo',
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 20),
              // كارت الذكر الحالي
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E30),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.amber.withOpacity(0.2)),
                ),
                child: Text(
                  _azkar[_currentAzkarIndex],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
              const SizedBox(height: 50),

              // أنيميشن السبحة الدوارة والعداد جواها
              GestureDetector(
                onTap: _incrementCounter,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // الأيقونة اللي بتلف
                    AnimatedRotation(
                      turns: _turns,
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        Icons
                            .brightness_low_rounded, // شكل دائري زخرفي يشبه السبحة
                        size: 220,
                        color: Colors.amber.withOpacity(0.8),
                      ),
                    ),
                    // الدائرة الداخلية للعداد
                    Container(
                      width: 150,
                      height: 150,
                      decoration: const BoxDecoration(
                        color: Color(0xFF0F0F1A),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '$_counter',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              '/ 100',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              const Text(
                "اضغط على الدائرة للتسبيح",
                style: TextStyle(
                  color: Colors.white70,
                  fontFamily: 'Cairo',
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 20),

              // زرار التصفير وإعادة البدء
              IconButton(
                onPressed: _resetCounter,
                icon: const Icon(
                  Icons.refresh_rounded,
                  size: 30,
                  color: Colors.redAccent,
                ),
                tooltip: "إعادة تعيين العداد",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
