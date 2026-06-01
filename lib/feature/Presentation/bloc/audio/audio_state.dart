import 'package:equatable/equatable.dart';

abstract class AudioState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AudioInitial extends AudioState {}

class AudioLoading extends AudioState {}

class AudioError extends AudioState {
  final String message;
  AudioError(this.message);
}

class AudioPlaying extends AudioState {
  final Duration position;
  final Duration duration;
  AudioPlaying({required this.position, required this.duration});
}

class AudioPaused extends AudioState {
  final Duration position;
  final Duration duration;
  AudioPaused({required this.position, required this.duration});
}
