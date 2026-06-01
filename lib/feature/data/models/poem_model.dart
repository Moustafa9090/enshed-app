// ignore_for_file: annotate_overrides, overridden_fields

import 'package:enshed/feature/logic/entities/poem_entity.dart';

class PoemModel extends PoemEntity {
  final String id;

  final String baherName;

  final String title;

  final String txtPath;

  final List<AudioVariantModel> audioVariants;

  final bool isFavorite;

  const PoemModel({
    required this.id,
    required this.baherName,
    required this.title,
    required this.txtPath,
    required this.audioVariants,
    this.isFavorite = false,
  }) : super(
         id: id,
         title: title,
         baherName: baherName,
         txtPath: txtPath,
         audioVariants: audioVariants, // بنمررها للـ Entity
         isFavorite: isFavorite,
       );

  factory PoemModel.fromJson(Map<String, dynamic> json) {
    // 1. قراءة لستة الطوابع من الـ JSON بشكل ديناميكي آمن
    var variantsList = json['audioVariants'] as List?;
    List<AudioVariantModel> parsedVariants = variantsList != null
        ? variantsList.map((i) => AudioVariantModel.fromJson(i)).toList()
        : [];

    return PoemModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      txtPath: json['txtPath'] ?? '',
      baherName: json['baherName'] ?? '',
      audioVariants: parsedVariants, // ✅ باصينا اللستة الحقيقية المقروءة بنجاح!
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  PoemEntity toEntity() => this;
}

class AudioVariantModel {
  final String name;
  final String path;

  AudioVariantModel({required this.name, required this.path});

  factory AudioVariantModel.fromJson(Map<String, dynamic> json) {
    return AudioVariantModel(
      name: json['name'] ?? "",
      path: json['path'] ?? "",
    );
  }
}
