part of 'sources_cubit.dart';

@immutable
abstract class SourcesState {}

class SourcesInitial extends SourcesState {}

class SourcesLoading extends SourcesState {}

class SourcesSuccess extends SourcesState {
  final List<SourceDM> sources;

  SourcesSuccess(this.sources);
}

class SourcesFailure extends SourcesState {
  final String errorMessage;

  SourcesFailure(this.errorMessage);
}
