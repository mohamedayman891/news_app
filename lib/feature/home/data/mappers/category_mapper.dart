import 'package:news_app/feature/home/data/model/category_dm.dart';
import 'package:news_app/feature/home/domain/entities/category.dart';

class CategoryMapper {
  Category toCategory(CategoryDM category) => Category(
    name: category.name,
    imageDark: category.imageDark,
    imageLight: category.imageLight,
  );

  List<Category> toCategories(List<CategoryDM> categories) =>
      categories.map(toCategory).toList();
}
