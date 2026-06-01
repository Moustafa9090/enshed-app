// ignore_for_file: override_on_non_overriding_member, avoid_print
import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/poem_model.dart';
import 'poem_local_data_source.dart';

class PoemLocalDataSourceImpl implements PoemLocalDataSource {
  PoemLocalDataSourceImpl();

  @override
  Future<void> initDatabase() async {
    print("ℹ️ Direct JSON mode active.");
  }

  // ✅ التعديل هنا: هنضيف باراميتر ياخد المسار اللي إحنا عايزينه
  // ملاحظة: لو الـ Interface مش بيسمح بباراميتر، هنضطر نعدل الـ Interface الأول
  @override
  Future<List<PoemModel>> getCachedPoems({String? path}) async {
    try {
      // 💡 لو بعتنا مسار (مثلاً assets/data/sea_1.json) يفتحه، لو مبعتناش يفتح الاندكس
      final String finalPath = path ?? 'assets/data/seas_index.json';

      print("📂 جاري القراءة من ملف: $finalPath");

      final String response = await rootBundle.loadString(finalPath);
      final List<dynamic> data = json.decode(response);

      List<PoemModel> poems = data.map((e) => PoemModel.fromJson(e)).toList();

      print("✅ تم تحميل ${poems.length} قصيدة من $finalPath");
      return poems;
    } catch (e) {
      print("❌ خطأ في تحميل الـ JSON: $e");
      return [];
    }
  }

  @override
  Future<String> getPoemContent(String path) async {
    try {
      // هنا تمام، بيقرأ الملف النصي بالمسار اللي باعتينه
      print("📖 جاري قراءة محتوى الملف النصي من: $path");
      return await rootBundle.loadString(path);
    } catch (e) {
      print("❌ خطأ في تحميل نص القصيدة: $e");
      return "خطأ في تحميل نص القصيدة من المسار: $path";
    }
  }

  @override
  Future<void> cachePoems(List<PoemModel> poemsToCache) async {
    print("ℹ️ Cache ignored.");
  }
}
