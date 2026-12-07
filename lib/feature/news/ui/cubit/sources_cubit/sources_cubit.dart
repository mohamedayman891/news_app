import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:news_app/feature/news/domain/entities/source.dart';
import 'package:news_app/feature/news/domain/use_case/load_sources_use_case.dart';
part 'sources_state.dart';

class SourcesCubit extends Cubit<SourcesState> {
  SourcesCubit({required this.loadSourcesUseCase}) : super(SourcesInitial());
  final LoadSourcesUseCase loadSourcesUseCase;

  Future<void> loadSources(String category) async {
    emit(SourcesLoading());
    try {
      var sources = await loadSourcesUseCase.call(category);
      emit(SourcesSuccess(sources: sources));
    } catch (e) {
      emit(SourcesFailure(errorMessage: e.toString()));
    }
  }
}
