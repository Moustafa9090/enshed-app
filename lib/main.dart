// ignore_for_file: depend_on_referenced_packages, unnecessary_import
import 'package:enshed/feature/Presentation/bloc/audio/audio_bloc.dart';
import 'package:enshed/feature/Presentation/bloc/poem/poem_bloc.dart';
import 'package:enshed/feature/Presentation/bloc/poem/poem_content_bloc.dart';
import 'package:enshed/feature/Presentation/bloc/poem/poem_event.dart';
import 'package:enshed/feature/Presentation/screens/spalsh_screen.dart';
import 'package:enshed/feature/logic/repositories/poem_repository.dart';
import 'package:enshed/injection_container.dart' as di;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const Enashd());
}

class Enashd extends StatelessWidget {
  const Enashd({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // ملاحظة: الـ ..add يفضل يتم استدعاؤه هنا لضمان بداية التحميل فور تشغيل التطبيق
        BlocProvider<PoemBloc>(
          create: (context) => di.sl<PoemBloc>()..add(GetAllPoemsEvent()),
        ),
        BlocProvider<AudioBloc>(create: (context) => di.sl<AudioBloc>()),
        BlocProvider<PoemContentBloc>(
          create: (context) =>
              PoemContentBloc(repository: di.sl<PoemRepository>()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Anashd App',
        theme: ThemeData(
          brightness: Brightness.light,
          primarySwatch: Colors.deepPurple,
          scaffoldBackgroundColor: Colors.white,
        ),
        darkTheme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: Colors.black,
        ),
        themeMode: ThemeMode.system,
        home: const SpalshScreen(),
      ),
    );
  }
}
