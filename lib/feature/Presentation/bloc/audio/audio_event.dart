import 'package:equatable/equatable.dart';

abstract class AudioEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class PlayAudio extends AudioEvent {
  final String audioPath;
  // تعديل: خليناها بسيطة ومباشرة
  PlayAudio({required this.audioPath});

  @override
  List<Object?> get props => [audioPath];
}

class PauseAudio extends AudioEvent {}

class ResumeAudio extends AudioEvent {}

class UpdateProgress extends AudioEvent {
  final Duration position;
  final Duration duration;
  UpdateProgress({required this.position, required this.duration});
}

class SeekAudio extends AudioEvent {
  final Duration position;
  SeekAudio(this.position);
}

class StopAudio extends AudioEvent {}
