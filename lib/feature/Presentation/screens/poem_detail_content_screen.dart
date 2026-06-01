// ignore_for_file: unnecessary_null_comparison, deprecated_member_use, unnecessary_string_interpolations, use_build_context_synchronously, avoid_print
import 'package:enshed/feature/Presentation/bloc/audio/audio_bloc.dart';
import 'package:enshed/feature/Presentation/bloc/audio/audio_event.dart';
import 'package:enshed/feature/logic/entities/poem_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/audio_player_widget.dart';
import 'package:enshed/feature/Presentation/bloc/poem/poem_content_bloc.dart';

class PoemDetailPage extends StatefulWidget {
  final PoemEntity poem;
  const PoemDetailPage({super.key, required this.poem});

  @override
  State<PoemDetailPage> createState() => _PoemDetailPageState();
}

class _PoemDetailPageState extends State<PoemDetailPage> {
  late final bool hasAudio =
      widget.poem.audioVariants != null && widget.poem.audioVariants.isNotEmpty;
  @override
  void initState() {
    super.initState();
    // 🚀 جلب نص القصيدة أول ما الشاشة تفتح
    context.read<PoemContentBloc>().add(
      LoadPoemContentEvent(widget.poem.txtPath),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 🎯 فحص ديناميكي: هل القصيدة الحالية تحتوي على طوابع صوتية في الـ JSON؟
    final bool hasAudio =
        widget.poem.audioVariants != null &&
        widget.poem.audioVariants.isNotEmpty;

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          // إيقاف الصوت أوتوماتيكياً عند الخروج من الصفحة
          context.read<AudioBloc>().add(StopAudio());
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0F0F1A), // خلفية داكنة فخمة
        appBar: AppBar(
          title: Text(
            widget.poem.title,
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
        body: BlocBuilder<PoemContentBloc, PoemContentState>(
          builder: (context, state) {
            if (state is PoemContentLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.amber),
              );
            }

            if (state is PoemContentSuccess) {
              // تقسيم النص لأسطر وتنظيفها
              List<String> lines = state.content
                  .split('\n')
                  .where((l) => l.trim().isNotEmpty)
                  .toList();

              return Column(
                children: [
                  // 📜 الجزء الأول: عرض أبيات القصيدة (شغال دايماً حتى لو مفيش صوت)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 8.0,
                      ),
                      child: ListView.builder(
                        itemCount: lines.length,
                        itemBuilder: (context, index) {
                          final String currentLine = lines[index];

                          List<String> parts = [];
                          if (currentLine.contains('**')) {
                            parts = currentLine.split('**');
                          } else {
                            parts = currentLine.split(RegExp(r'\s{4,}'));
                          }

                          if (parts.length < 2 || parts[1].trim().isEmpty) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: Center(
                                child: Text(
                                  currentLine.trim(),
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.amber.shade300,
                                    fontFamily: 'Cairo',
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            );
                          }

                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10.0),
                            child: Directionality(
                              textDirection: TextDirection.rtl,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Text(
                                      parts[0].trim(),
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                        height: 1.5,
                                        fontFamily: 'Cairo',
                                      ),
                                      textAlign: TextAlign.right,
                                    ),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12.0,
                                    ),
                                    child: Text(
                                      "*",
                                      style: TextStyle(
                                        color: Colors.amber,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      parts[1].trim(),
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.grey.shade300,
                                        height: 1.5,
                                        fontFamily: 'Cairo',
                                      ),
                                      textAlign: TextAlign.left,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // 🎯 الجزء الثاني: منطقة الأصوات المتاحة والمشغل
                  // 🔥 الـ اللوجيك السحري: لو القصيدة ملهاش طوابع صوتية في الـ JSON، الجزء ده هيختفي تماماً وتظهر الأبيات كاملة الموت
                  if (hasAudio)
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF161626),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 15,
                            offset: const Offset(0, -5),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(
                              top: 12,
                              right: 16,
                              left: 16,
                            ),
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                "الطوابع المتاحة لهذه القصيدة:",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.amber,
                                  fontSize: 14,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                            ),
                          ),

                          // 🌟 قائمة الطوابع تظهر دايماً وبشكل مستقل عن حالة الـ Player
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                              vertical: 10,
                            ),
                            child: Row(
                              children: widget.poem.audioVariants.map((
                                variant,
                              ) {
                                return Padding(
                                  padding: const EdgeInsets.only(left: 8.0),
                                  child: ActionChip(
                                    avatar: const Icon(
                                      Icons.mic_none_rounded,
                                      size: 18,
                                      color: Colors.white,
                                    ),
                                    label: Text(
                                      variant.name,
                                      style: const TextStyle(
                                        fontFamily: 'Cairo',
                                      ),
                                    ),
                                    onPressed: () {
                                      // 🚀 تشغيل الصوت فوراً عند الضغط
                                      context.read<AudioBloc>().add(
                                        PlayAudio(audioPath: variant.path),
                                      );
                                    },
                                    backgroundColor: Colors.deepPurple.shade700,
                                    labelStyle: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),

                          // هنا بنعرض الـ Player widget اللي هيظهر جواه السلايدر والتحكم
                          AudioPlayerWidget(poem: widget.poem),
                        ],
                      ),
                    ),
                ],
              );
            }

            if (state is PoemContentError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }

            return const Center(
              child: Text(
                "جاري تحميل أبيات القصيدة...",
                style: TextStyle(color: Colors.white, fontFamily: 'Cairo'),
              ),
            );
          },
        ),
      ),
    );
  }
}
