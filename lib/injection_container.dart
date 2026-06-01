import 'package:enshed/feature/Presentation/bloc/audio/audio_bloc.dart';
import 'package:enshed/feature/Presentation/bloc/poem/poem_bloc.dart';
import 'package:enshed/feature/Presentation/bloc/poem/poem_content_bloc.dart';
import 'package:enshed/feature/data/Source/poem_local_data_source.dart';
import 'package:enshed/feature/data/repositories/poem_repository_impl.dart';
import 'package:enshed/feature/logic/repositories/poem_repository.dart';
import 'package:get_it/get_it.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';
// استيراد ملفاتك (تأكد من المسارات صح)

final sl = GetIt.instance;

Future<void> init() async {
  //! Features
  // Bloc
  sl.registerFactory(() => PoemBloc(repository: sl()));
  sl.registerFactory(() => AudioBloc(player: sl()));

  // Repository
  sl.registerLazySingleton<PoemRepository>(
    () => PoemRepositoryImpl(localDataSource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<PoemLocalDataSource>(
    () => PoemLocalDataSourceImpl(), // مابقاش بياخد sl() بتاع الـ Box
  );

  //! Core & External
  final sharedPrefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPrefs);
  sl.registerLazySingleton(() => AudioPlayer());
  sl.registerFactory(() => PoemContentBloc(repository: sl()));
}
