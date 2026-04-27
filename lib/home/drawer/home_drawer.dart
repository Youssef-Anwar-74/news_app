import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/home/drawer/cubit/theme_cubit.dart';
import 'package:news_app/home/drawer/divider_item.dart';
import 'package:news_app/home/drawer/drawer_item.dart';
import 'package:news_app/home/drawer/selected_item.dart';
import 'package:news_app/utils/app_assets.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_styles.dart';

class HomeDrawer extends StatelessWidget {
  final VoidCallback onDrawerItemClick;
  const HomeDrawer({super.key, required this.onDrawerItemClick});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Column(
      spacing: height * 0.02,
      children: [
        Container(
          alignment: Alignment.center,
          height: height * 0.25,
          color: AppColors.whiteColor,
          child: Text(
            "News App",
            style: AppStyles.bold24Black,
          ),
        ),
        InkWell(
            onTap: () {
              onDrawerItemClick();
            },
            child: DrawerItem(text: "Go To Home", iconName: AppAssets.homeIcon)),
        DividerItem(),
        DrawerItem(text: "Theme", iconName: AppAssets.themeIcon),
        BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, state) {
            return PopupMenuButton<ThemeMode>(
              offset: const Offset(0, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Theme.of(context).splashColor, width: 1),
              ),
              color: Theme.of(context).primaryColor,
              elevation: 8,
              onSelected: (ThemeMode mode) {
                context.read<ThemeCubit>().changeTheme(mode);
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<ThemeMode>>[
                PopupMenuItem<ThemeMode>(
                  value: ThemeMode.light,
                  child: Row(
                    children: [
                      Icon(Icons.light_mode,
                          color: Theme.of(context).splashColor),
                      const SizedBox(width: 12),
                      Text('Light',
                          style: Theme.of(context).textTheme.labelMedium),
                    ],
                  ),
                ),
                PopupMenuItem<ThemeMode>(
                  value: ThemeMode.dark,
                  child: Row(
                    children: [
                      Icon(Icons.dark_mode,
                          color: Theme.of(context).splashColor),
                      const SizedBox(width: 12),
                      Text('Dark',
                          style: Theme.of(context).textTheme.labelMedium),
                    ],
                  ),
                ),
              ],
              child: IgnorePointer(
                child: SelectedItem(
                  text: state == ThemeMode.dark ? "Dark" : "Light",
                  onPressed: () {},
                ),
              ),
            );
          },
        ),
        DividerItem(),
        DrawerItem(text: "Language", iconName: AppAssets.languageIcon),
        SelectedItem(
            text: "English",
            onPressed: () {
              // todo : show language bottom sheet
            }),
      ],
    );
  }
}
