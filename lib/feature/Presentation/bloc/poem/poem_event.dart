import 'package:equatable/equatable.dart';

abstract class PoemEvent extends Equatable {
  // ✅ أضفنا const هنا للأب عشان يسمح للأبناء يكونوا const
  const PoemEvent();

  @override
  List<Object?> get props => [];
}

// 1. حدث جلب قصائد بحر معين
class GetPoemsByBaherEvent extends PoemEvent {
  final String baherName;
  final String path;

  // ✅ دلوقتي الـ const ده هيشتغل عادي لأن الأب بقا const
  const GetPoemsByBaherEvent(this.baherName, this.path);

  @override
  List<Object?> get props => [baherName, path];
}

// 2. حدث جلب كل القصائد
class GetAllPoemsEvent extends PoemEvent {
  const GetAllPoemsEvent();
}

// 3. حدث Fetch (لو محتاجه)
class FetchPoems extends PoemEvent {
  const FetchPoems();
}

// 4. حدث قراءة نص القصيدة
class GetPoemContentEvent extends PoemEvent {
  final String txtPath;

  const GetPoemContentEvent(this.txtPath);

  @override
  List<Object?> get props => [txtPath];
}
