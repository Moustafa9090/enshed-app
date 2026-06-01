import 'package:enshed/feature/logic/entities/poem_entity.dart';
import 'package:equatable/equatable.dart';

abstract class PoemState extends Equatable {
  const PoemState(); // أضفنا const للأداء
  @override
  List<Object?> get props => [];
}

class PoemInitial extends PoemState {}

class PoemLoading extends PoemState {}

// حالة عرض لستة القصائد (زي ما هي)
class PoemsLoaded extends PoemState {
  final List<PoemEntity> poems;
  const PoemsLoaded(this.poems);

  @override
  List<Object?> get props => [poems];
}

// التعديل هنا: حالة عرض نص القصيدة (لازم تشيل اللستة معاها)
class PoemContentLoaded extends PoemState {
  final String content;
  final List<PoemEntity> poems; // أضفنا دي عشان الشاشة السوداء

  const PoemContentLoaded(this.content, this.poems);

  @override
  List<Object?> get props => [content, poems];
}

class PoemError extends PoemState {
  final String message;
  const PoemError(this.message);

  @override
  List<Object?> get props => [message];
}
