part of 'sources_cubit.dart';

@immutable
abstract class SourcesState {}

class SourcesInitial extends SourcesState {}

class SourcesLoading extends SourcesState {}

class SourcesSuccess extends SourcesState {
  final List<Source> sources;

  SourcesSuccess({required this.sources});
}

class SourcesFailure extends SourcesState {
  final String errorMessage;

  SourcesFailure({required this.errorMessage});
}
