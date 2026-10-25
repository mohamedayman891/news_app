import 'package:news_app/feature/home/domain/entities/category.dart';
import 'package:news_app/feature/home/domain/repo/home_repo.dart';

class LoadCategoriesUseCase {
  final HomeRepo homeRepo;

  LoadCategoriesUseCase({required this.homeRepo});

  Future<List<Category>> call() => homeRepo.loadCategories();
}
