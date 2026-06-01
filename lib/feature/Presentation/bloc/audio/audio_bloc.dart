// ignore_for_file: avoid_print, invalid_use_of_visible_for_testing_member
import 'package:flutter_bloc/flutter_bloc.dart';
import 'audio_event.dart';
import 'audio_state.dart';
import 'package:just_audio/just_audio.dart';

class AudioBloc extends Bloc<AudioEvent, AudioState> {
  final AudioPlayer player;

  AudioBloc({required this.player}) : super(AudioInitial()) {
    // 1. حدث تشغيل الصوت الديناميكي النظيف
    on<PlayAudio>((event, emit) async {
      emit(AudioLoading());
      try {
        String finalPath = event.audioPath.trim();

        if (finalPath.isEmpty) {
          emit(AudioError("مسار الصوت فارغ"));
          return;
        }

        print("🔗 [Audio Player] جاري البث المباشر من: $finalPath");

        // إيقاف أي صوت شغال حالياً لمنع تداخل الأصوات
        await player.stop();

        if (finalPath.startsWith('http')) {
          // تباصي الرابط الجاهز اللي جاي من الـ JSON علطول للمشغل
          await player.setAudioSource(AudioSource.uri(Uri.parse(finalPath)));
        } else {
          await player.setAudioSource(AudioSource.asset(finalPath));
        }

        player.play();

        emit(
          AudioPlaying(
            position: Duration.zero,
            duration: player.duration ?? Duration.zero,
          ),
        );
      } catch (e) {
        print("❌ خطأ في مشغل الصوت: $e");
        emit(AudioError("فشل تشغيل الصوت: $e"));
      }
    });

    // 2. حدث السحب في الـ Slider
    on<SeekAudio>((event, emit) async {
      await player.seek(event.position);
    });

    // 3. حدث الإيقاف المؤقت
    on<PauseAudio>((event, emit) async {
      await player.pause();
      emit(
        AudioPaused(
          position: player.position,
          duration: player.duration ?? Duration.zero,
        ),
      );
    });

    // 4. حدث الاستكمال
    on<ResumeAudio>((event, emit) async {
      player.play();
      emit(
        AudioPlaying(
          position: player.position,
          duration: player.duration ?? Duration.zero,
        ),
      );
    });

    // 5. حدث الإيقاف النهائي
    on<StopAudio>((event, emit) async {
      await player.stop();
      emit(AudioInitial());
    });
  }
}
