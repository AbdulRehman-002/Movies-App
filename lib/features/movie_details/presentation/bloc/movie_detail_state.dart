import 'package:equatable/equatable.dart';
import 'package:movies/features/watch/domain/entities/genre_entity.dart';

abstract class MovieDetailState extends Equatable {
  const MovieDetailState();

  @override
  List<Object?> get props => [];
}

class MovieDetailInitial extends MovieDetailState {}

class MovieDetailLoading extends MovieDetailState {}

class MovieDetailLoaded extends MovieDetailState {
  final List<GenreEntity> genres;

  const MovieDetailLoaded({required this.genres});

  @override
  List<Object?> get props => [genres];
}

class MovieDetailError extends MovieDetailState {
  final String message;

  const MovieDetailError({required this.message});

  @override
  List<Object?> get props => [message];
}