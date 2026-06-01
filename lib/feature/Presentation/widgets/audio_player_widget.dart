// ignore_for_file: deprecated_member_use
import 'package:enshed/feature/logic/entities/poem_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import '../bloc/audio/audio_bloc.dart';
import '../bloc/audio/audio_event.dart';

class AudioPlayerWidget extends StatelessWidget {
  final PoemEntity poem;

  const AudioPlayerWidget({super.key, required this.poem});

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }

  @override
  Widget build(BuildContext context) {
    final audioPlayer = context.read<AudioBloc>().player;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E30),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.amber.withOpacity(0.1), width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 🌟 1. عرض اسم الطابع الحالي مباشرة من الـ Stream
          StreamBuilder<SequenceState?>(
            stream: audioPlayer.sequenceStateStream,
            builder: (context, snapshot) {
              String activeVariantName = "اختر طابعاً للاستماع";
              final currentSource = audioPlayer.audioSource;

              if (currentSource is UriAudioSource) {
                final currentUri = currentSource.uri.toString().trim();
                for (var variant in poem.audioVariants) {
                  if (currentUri == variant.path.trim()) {
                    activeVariantName = variant.name;
                    break;
                  }
                }
              }

              final bool hasActiveSource = currentSource != null;

              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.music_note_rounded,
                      size: 16,
                      color: hasActiveSource ? Colors.amber : Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      hasActiveSource
                          ? "أنت تستمع إلى: $activeVariantName"
                          : activeVariantName,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        color: hasActiveSource ? Colors.amber : Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          Row(
            children: [
              // 🌟 2. زرار التشغيل والإيقاف مبني على الـ playingStream مباشرة لحركة سريعة
              StreamBuilder<bool>(
                stream: audioPlayer.playingStream,
                builder: (context, snapshot) {
                  final isPlaying = snapshot.data ?? false;
                  final hasSource = audioPlayer.audioSource != null;

                  return IconButton(
                    iconSize: 38,
                    visualDensity: VisualDensity.compact,
                    icon: Icon(
                      isPlaying
                          ? Icons.pause_circle_filled_rounded
                          : Icons.play_circle_filled_rounded,
                      color: hasSource ? Colors.amber : Colors.grey,
                    ),
                    onPressed: !hasSource
                        ? null
                        : () {
                            if (isPlaying) {
                              context.read<AudioBloc>().add(PauseAudio());
                            } else {
                              context.read<AudioBloc>().add(ResumeAudio());
                            }
                          },
                  );
                },
              ),

              // 🌟 3. السلايدر المتفاعل ثانية بثانية
              Expanded(
                child: StreamBuilder<Duration>(
                  stream: audioPlayer.positionStream,
                  builder: (context, snapshot) {
                    final position = snapshot.data ?? Duration.zero;
                    final duration = audioPlayer.duration ?? Duration.zero;
                    final hasSource = audioPlayer.audioSource != null;

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            trackHeight: 4.0,
                            thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 6.0,
                            ),
                            activeTrackColor: Colors.amber,
                            inactiveTrackColor: Colors.white12,
                            thumbColor: Colors.amber,
                          ),
                          child: Slider(
                            min: 0.0,
                            max: duration.inMilliseconds.toDouble() > 0
                                ? duration.inMilliseconds.toDouble()
                                : 1.0,
                            value: position.inMilliseconds.toDouble().clamp(
                              0.0,
                              duration.inMilliseconds.toDouble() > 0
                                  ? duration.inMilliseconds.toDouble()
                                  : 1.0,
                            ),
                            onChanged: !hasSource
                                ? null
                                : (value) {
                                    context.read<AudioBloc>().add(
                                      SeekAudio(
                                        Duration(milliseconds: value.toInt()),
                                      ),
                                    );
                                  },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _formatDuration(position),
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.white70,
                                ),
                              ),
                              Text(
                                _formatDuration(duration),
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
