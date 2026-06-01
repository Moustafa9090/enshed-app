import 'package:enshed/feature/Presentation/bloc/poem/poem_content_bloc.dart';
import 'package:enshed/feature/Presentation/screens/poem_detail_content_screen.dart';
import 'package:enshed/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:enshed/feature/Presentation/bloc/poem/poem_bloc.dart';
import 'package:enshed/feature/Presentation/bloc/poem/poem_state.dart';
// 1️⃣ تأكد إنك بتستدعي ملف صفحة التفاصيل هنا (عدل المسار لو الفولدرات عندك مختلفة)

class PoemListScreen extends StatelessWidget {
  final String baherName;
  const PoemListScreen({super.key, required this.baherName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFF0F0F1A,
      ), // خلفية داكنة فخمة متناسقة مع باقي التطبيق
      appBar: AppBar(
        title: Text(
          baherName,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontFamily: 'Cairo',
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: BlocBuilder<PoemBloc, PoemState>(
        builder: (context, state) {
          if (state is PoemLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.amber),
            );
          }

          if (state is PoemsLoaded) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: state.poems.length,
                itemBuilder: (context, index) {
                  final poem = state.poems[index];

                  return ListTile(
                    leading: const Icon(Icons.book, color: Colors.amber),
                    title: Text(
                      poem.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Cairo',
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.right,
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Colors.grey,
                    ),
                    onTap: () {
                      // 🚀 التعديل السحري: بنمرر الـ BlocProvider للشاشة الجديدة عشان نمنع الـ NoSuchMethodError
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BlocProvider<PoemContentBloc>(
                            create: (context) =>
                                sl<
                                  PoemContentBloc
                                >(), // بيجيب نسخة جديدة نظيفة خاصة بالقصيدة دي
                            child: PoemDetailPage(poem: poem),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            );
          }

          if (state is PoemError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          return const Center(
            child: Text(
              "لا توجد قصائد في هذا البحر",
              style: TextStyle(color: Colors.white),
            ),
          );
        },
      ),
    );
  }
}
