// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

class BaherCardWidget extends StatelessWidget {
  final String title;
  final String path;
  final bool isStaticCard; // لمنع التضارب في ألوان كروت الورد والفرش

  const BaherCardWidget({
    super.key,
    required this.title,
    required this.path,
    this.isStaticCard = false,
  });

  @override
  Widget build(BuildContext context) {
    // تنسيق الألوان: لو كارد ورد أو فرش نديله لون مميز (ذهبي مثلاً)، لو بحر نديله البنفسجي العادي
    final List<Color> gradientColors = isStaticCard
        ? [Colors.amber.shade600, Colors.amber.shade800]
        : [Colors.deepPurple.shade400, Colors.deepPurple.shade700];

    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(colors: gradientColors),
        ),
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),
          ),
        ),
      ),
    );
  }
}
