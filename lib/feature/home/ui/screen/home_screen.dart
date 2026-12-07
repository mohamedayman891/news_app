import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/app_assets.dart';
import 'package:news_app/core/utils/app_colors.dart';
import 'package:news_app/core/utils/build_context_extensions.dart';
import 'package:news_app/core/utils/service_locator.dart';
import 'package:news_app/feature/home/ui/screen/widgets/app_drawer.dart';
import 'package:news_app/feature/home/ui/screen/widgets/category_item.dart';
import 'package:news_app/feature/home/domain/entities/category.dart';
import 'package:news_app/feature/home/ui/cubit/home_cubit/home_cubit.dart';
import 'package:news_app/feature/home/ui/cubit/home_cubit/home_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(showGotoHome: false),
      appBar: AppBar(
        title: Text("Home"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Image.asset(
              AppAssets.icSearch,
              color: context.theme.secondaryColor,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Good Morning \nHere is Some News For You",
                style: context.theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: BlocBuilder<HomeCubit, HomeState>(
                  bloc: getIt<HomeCubit>()..loadCategories(),
                  builder: (context, state) {
                    if (state is HomeSuccess) {
                      return buildCategoryList(state.categories);
                    } else if (state is HomeFailure) {
                      return Center(
                        child: Text(
                          state.errorMessage,
                          style: context.theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.red,
                          ),
                        ),
                      );
                    } else {
                      return const Center(child: CircularProgressIndicator());
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCategoryList(List<Category> categories) => ListView.builder(
    itemCount: categories.length,
    itemBuilder: (context, index) =>
        CategoryItem(category: categories[index], isLeftSidedText: index.isOdd),
  );
}
