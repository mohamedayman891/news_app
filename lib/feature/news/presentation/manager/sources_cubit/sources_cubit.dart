import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:news_app/feature/news/data/model/sources_response.dart';
import 'package:news_app/feature/news/data/repo/news_repo.dart';
part 'sources_state.dart';

class SourcesCubit extends Cubit<SourcesState> {
  SourcesCubit({required this.newsRepo}) : super(SourcesInitial());
  final NewsRepo newsRepo;

  Future<void> loadSources(String category) async {
    emit(SourcesLoading());
    try {
      var sources = await newsRepo.loadSources(category);
      emit(SourcesSuccess(sources));
    } catch (e) {
      emit(SourcesFailure(e.toString()));
    }
  }
}
