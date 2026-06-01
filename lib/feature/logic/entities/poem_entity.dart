import 'package:enshed/feature/data/models/poem_model.dart';
import 'package:equatable/equatable.dart';

class PoemEntity extends Equatable {
  final String id;
  final String baherName;
  final String title;
  final String txtPath;
  final bool isFavorite;
  final List<AudioVariantModel> audioVariants;

  const  PoemEntity({
    required this.id,
    required this.baherName,
    required this.title,
    required this.txtPath,
    this.isFavorite = false,
    required this.audioVariants,
  });

  @override
  List<Object?> get props => [
    id,
    baherName,
    title,
    txtPath,
    isFavorite,
    audioVariants,
  ];
}
