// ignore_for_file: avoid_print
import 'package:enshed/feature/Presentation/bloc/poem/poem_event.dart';
import 'package:enshed/feature/Presentation/bloc/poem/poem_state.dart';
import 'package:enshed/feature/logic/entities/poem_entity.dart';
import 'package:enshed/feature/logic/repositories/poem_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PoemBloc extends Bloc<PoemEvent, PoemState> {
  final PoemRepository repository;

  PoemBloc({required this.repository}) : super(PoemInitial()) {
    // 1. جلب كل القصائد
    on<FetchPoems>((event, emit) async {
      emit(PoemLoading());
      try {
        final result = await repository.getAllPoems();
        result.fold(
          (failure) => emit(const PoemError("فشل تحميل البيانات")),
          (poems) => emit(PoemsLoaded(poems)),
        );
      } catch (e) {
        emit(PoemError("حدث خطأ: $e"));
      }
    });

    // 2. تهيئة البيانات
    on<GetAllPoemsEvent>((event, emit) async {
      emit(PoemLoading());
      await repository.initializeData();
      final result = await repository.getAllPoems();
      result.fold(
        (failure) => emit(const PoemError("فشل في تهيئة البيانات")),
        (poems) => emit(PoemsLoaded(poems)),
      );
    });

    // 3. جلب قصائد بحر معين (للقائمة)
    // 3. جلب قصائد بحر معين
    on<GetPoemsByBaherEvent>((event, emit) async {
      emit(PoemLoading());
      // دلوقتي event.path هتكون مقروءة ومش هتدي إيرور
      final result = await repository.getPoemsByBaher(
        event.baherName,
        path: event.path,
      );

      result.fold(
        (failure) => emit(const PoemError("فشل تحميل القصائد")),
        (poems) => emit(PoemsLoaded(poems)),
      );
    });

    // 4. جلب محتوى القصيدة (التكست)
    on<GetPoemContentEvent>((event, emit) async {
      List<PoemEntity> currentPoems = [];
      if (state is PoemsLoaded) {
        currentPoems = (state as PoemsLoaded).poems;
      }

      emit(PoemLoading());
      // ✅ بننادي getPoemContent مباشرة بالمسار بتاع الـ txt
      final result = await repository.getPoemContent(event.txtPath);

      result.fold(
        (failure) => emit(const PoemError("تعذر تحميل النص")),
        (content) => emit(PoemContentLoaded(content, currentPoems)),
      );
    });
  }
}
