import 'package:news_app/feature/home/data/data_sources/local_data_source/home_local_data_source.dart';
import 'package:news_app/feature/home/data/model/category_dm.dart';

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  @override
  Future<List<CategoryDM>> loadCategories() async => CategoryDM.categories;
}
