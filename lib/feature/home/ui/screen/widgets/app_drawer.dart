import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/cubit/theme/app_theme_cubit.dart';
import 'package:news_app/core/utils/app_assets.dart';
import 'package:news_app/core/utils/app_colors.dart';
import 'package:news_app/core/utils/build_context_extensions.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.showGotoHome});
  final bool showGotoHome;
  @override
  Widget build(BuildContext context) {
    var themeCubit = context.read<AppThemeCubit>();
    return Drawer(
      child: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              color: AppColors.white,
              child: Center(
                child: Text(
                  "News App",
                  style: context.theme.textTheme.titleLarge?.copyWith(
                    color: AppColors.black,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 8,
            child: Container(
              padding: EdgeInsets.all(16),
              color: AppColors.black,
              child: Column(
                children: [
                  if (showGotoHome)
                    InkWell(
                      onTap: () {
                        GoRouter.of(context).pop();
                        GoRouter.of(context).pop();
                      },
                      child: Row(
                        children: [
                          Image.asset(AppAssets.icHome),
                          const SizedBox(width: 5),
                          Text(
                            "Go To Home",
                            style: context.theme.textTheme.bodyLarge?.copyWith(
                              color: AppColors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (showGotoHome)
                    const Divider(color: AppColors.grey, height: 30),
                  Row(
                    children: [
                      Image.asset(AppAssets.icTheme),
                      const SizedBox(width: 5),
                      Text(
                        "Theme",
                        style: context.theme.textTheme.bodyLarge?.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: context.height * 0.065,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.white, width: 1),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<ThemeMode>(
                        items: [
                          DropdownMenuItem(
                            value: ThemeMode.light,
                            child: Text("Light"),
                          ),
                          DropdownMenuItem(
                            value: ThemeMode.dark,
                            child: Text("Dark"),
                          ),
                        ],
                        value: themeCubit.themeMode,
                        style: context.theme.textTheme.bodyLarge?.copyWith(
                          color: AppColors.white,
                        ),
                        icon: Image.asset(AppAssets.icArrow),
                        elevation: 0,
                        isExpanded: true,
                        dropdownColor: AppColors.black,
                        onChanged: (value) {
                          if (value != null) themeCubit.changeTheme(value);
                        },
                      ),
                    ),
                  ),
                  const Divider(color: AppColors.grey, height: 40),
                  Row(
                    children: [
                      Image.asset(AppAssets.icLanguage),
                      const SizedBox(width: 5),
                      Text(
                        "Language",
                        style: context.theme.textTheme.bodyLarge?.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: context.height * 0.065,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.white, width: 1),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "English",
                          style: context.theme.textTheme.bodyLarge?.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Image.asset(AppAssets.icArrow),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
