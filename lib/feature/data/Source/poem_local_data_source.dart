// ignore_for_file: avoid_print

import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/poem_model.dart';

abstract class PoemLocalDataSource {
  Future<void> initDatabase();
  Future<List<PoemModel>> getCachedPoems({String? path});
  Future<String> getPoemContent(String txtPath);
}

class PoemLocalDataSourceImpl implements PoemLocalDataSource {
  PoemLocalDataSourceImpl();
  @override
  Future<void> initDatabase() async {
    // سيبها فاضية، المهم تكون موجودة
  }
  @override
  Future<List<PoemModel>> getCachedPoems({String? path}) async {
    try {
      final String finalPath = path ?? 'assets/data/seas_index.json';
      final String response = await rootBundle.loadString(finalPath);
      final List<dynamic> data = json.decode(response);
      return data.map((e) => PoemModel.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<String> getPoemContent(String txtPath) async {
    try {
      return await rootBundle.loadString(txtPath);
    } catch (e) {
      return "عذراً، لم يتم العثور على نص هذه القصيدة.";
    }
  }
}
