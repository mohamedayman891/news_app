import 'package:news_app/feature/home/domain/entities/category.dart';

abstract class HomeRepo {
  Future<List<Category>> loadCategories();
}
