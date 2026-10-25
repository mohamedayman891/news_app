import 'package:news_app/feature/home/data/model/category_dm.dart';

abstract class HomeLocalDataSource {
  Future<List<CategoryDM>> loadCategories();
}
