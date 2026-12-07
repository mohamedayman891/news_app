import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/home/domain/use_case/load_categories_use_case.dart';
import 'package:news_app/feature/home/ui/cubit/home_cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final LoadCategoriesUseCase loadCategoriesUseCase;

  HomeCubit({required this.loadCategoriesUseCase}) : super(HomeInitial());

  Future<void> loadCategories() async {
    emit(HomeLoading());
    try {
      var response = await loadCategoriesUseCase.call();
      emit(HomeSuccess(categories: response));
    } catch (e) {
      emit(HomeFailure(errorMessage: e.toString()));
    }
  }
}
