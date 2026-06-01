import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:enshed/feature/logic/repositories/poem_repository.dart';

// --- States (حالات نص القصيدة) ---
abstract class PoemContentState {}

class PoemContentInitial extends PoemContentState {}

class PoemContentLoading extends PoemContentState {}

class PoemContentSuccess extends PoemContentState {
  final String content;
  PoemContentSuccess(this.content);
}

class PoemContentError extends PoemContentState {
  final String message;
  PoemContentError(this.message);
}

// --- Events (أحداث نص القصيدة) ---
class LoadPoemContentEvent {
  final String path;
  LoadPoemContentEvent(this.path);
}

// --- Bloc الرئيسي لنص القصيدة ---
class PoemContentBloc extends Bloc<LoadPoemContentEvent, PoemContentState> {
  final PoemRepository repository;

  PoemContentBloc({required this.repository}) : super(PoemContentInitial()) {
    on<LoadPoemContentEvent>((event, emit) async {
      emit(PoemContentLoading());
      final result = await repository.getPoemContent(event.path);
      result.fold(
        (failure) => emit(PoemContentError("فشل تحميل نص القصيدة")),
        (content) => emit(PoemContentSuccess(content)),
      );
    });
  }
}
