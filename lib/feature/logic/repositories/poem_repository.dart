import 'package:dartz/dartz.dart';
import 'package:enshed/core/error/failures.dart';
import 'package:enshed/feature/logic/entities/poem_entity.dart'; // لو حملت dartz

abstract class PoemRepository {
  Future<void> initializeData(); // ضيف السطر ده هنا
  Future<Either<Failure, List<PoemEntity>>> getAllPoems();
  Future<Either<Failure, String>> getPoemContent(String path);
  Future<Either<Failure, List<PoemEntity>>> getPoemsByBaher(
    String baherName, {
    String? path,
  });
}
