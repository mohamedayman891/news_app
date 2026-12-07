import 'package:news_app/feature/home/data/model/category_dm.dart';
import 'package:news_app/feature/home/domain/entities/category.dart';

class CategoryMapper {
  Category toCategory(CategoryDM categoryDM) => Category(
    name: categoryDM.name,
    imageDark: categoryDM.imageDark,
    imageLight: categoryDM.imageLight,
  );

  List<Category> toCategories(List<CategoryDM> categories) =>
      categories.map(toCategory).toList();
}
