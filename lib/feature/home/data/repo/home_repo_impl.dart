import 'package:news_app/feature/home/data/data_sources/local_data_source/home_local_data_source.dart';
import 'package:news_app/feature/home/data/mappers/category_mapper.dart';
import 'package:news_app/feature/home/domain/entities/category.dart';
import 'package:news_app/feature/home/domain/repo/home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  final HomeLocalDataSource homeLocalDataSource;
  final CategoryMapper categoryMapper;

  HomeRepoImpl({required this.homeLocalDataSource, required this.categoryMapper});

  @override
  Future<List<Category>> loadCategories() async =>
      categoryMapper.toCategories(await homeLocalDataSource.loadCategories());
}
