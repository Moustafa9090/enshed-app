// ignore_for_file: avoid_print
import 'package:dartz/dartz.dart';
import 'package:enshed/feature/data/Source/poem_local_data_source.dart';
import 'package:enshed/feature/logic/entities/poem_entity.dart';
import 'package:enshed/feature/logic/repositories/poem_repository.dart';
import '../../../../core/error/failures.dart';

class PoemRepositoryImpl implements PoemRepository {
  final PoemLocalDataSource localDataSource;

  PoemRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<PoemEntity>>> getPoemsByBaher(
    String baherName, {
    String? path,
  }) async {
    try {
      String? finalPath = path;

      // 💡 حماية خارقة: لو الـ path جاي null، أو جاي بمسار عربي غلط (زي assets/data/البحر الاول.json)
      // الـ Repo هيجبره يروح للملف الـ سليم فورا غصب عن الـ UI القديم
      if (finalPath == null ||
          finalPath.contains('البحر') ||
          !finalPath.contains('sea_')) {
        if (baherName.contains('الاول')) finalPath = 'assets/data/sea_1.json';
        if (baherName.contains('الثاني')) finalPath = 'assets/data/sea_2.json';
        if (baherName.contains('الثالث')) finalPath = 'assets/data/sea_3.json';
        if (baherName.contains('الرابع')) finalPath = 'assets/data/sea_4.json';
        if (baherName.contains('الخامس')) finalPath = 'assets/data/sea_5.json';
        if (baherName.contains('السادس')) finalPath = 'assets/data/sea_6.json';
        if (baherName.contains('السابع')) finalPath = 'assets/data/sea_7.json';
        if (baherName.contains('الثامن')) finalPath = 'assets/data/sea_8.json';
        if (baherName.contains('التاسع')) finalPath = 'assets/data/sea_9.json';
      }

      print(
        "🎯 [Repo Force Path] المسار النهائي المجبر عليه التطبيق: $finalPath",
      );

      // جلب البيانات بالمسار الآمن المفروض
      final allModels = await localDataSource.getCachedPoems(path: finalPath);

      String clean(String text) {
        return text
            .trim()
            .replaceAll('أ', 'ا')
            .replaceAll('إ', 'ا')
            .replaceAll('آ', 'ا')
            .replaceAll('ة', 'ه')
            .replaceAll('ى', 'ي')
            .replaceAll(' ', '');
      }

      final filteredModels = allModels.where((poem) {
        String cleanJsonName = clean(poem.baherName);
        String cleanTargetName = clean(baherName);
        return cleanJsonName.contains(cleanTargetName) ||
            cleanTargetName.contains(cleanJsonName);
      }).toList();

      print(
        "🔎 [DEBUG Repo] البحث عن: '$baherName' | النتيجة الحالية: ${filteredModels.length} قصيدة",
      );

      final entities = filteredModels.map((model) => model.toEntity()).toList();
      return Right(entities);
    } catch (e) {
      print("❌ Repository Error: $e");
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, String>> getPoemContent(String path) async {
    try {
      print("📂 محاولة فتح المسار: $path");
      if (path.endsWith('.json')) {
        print("⚠️ تحذير: تم طلب ملف JSON كأنه نص قصيدة!");
        return Left(CacheFailure());
      }
      final content = await localDataSource.getPoemContent(path);
      return Right(content);
    } catch (e) {
      print("❌ Error: $e");
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<PoemEntity>>> getAllPoems() async {
    try {
      final allModels = await localDataSource.getCachedPoems();
      return Right(allModels.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> initializeData() async {
    try {
      await localDataSource.getCachedPoems();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}
