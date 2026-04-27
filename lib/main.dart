import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/home/drawer/cubit/language_cubit.dart';
import 'package:news_app/home/drawer/cubit/theme_cubit.dart';
import 'package:news_app/home/home_screen.dart';
import 'package:news_app/home/news/news_details_screen.dart';
import 'package:news_app/utils/my_bloc_observer.dart';
import 'utils/app_routes.dart';
import 'utils/app_theme.dart';

void main() {
  Bloc.observer = MyBlocObserver();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeCubit()),
        BlocProvider(create: (context) => LanguageCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: AppRoutes.homeRouteName,
          routes: {
            AppRoutes.homeRouteName: (context) => const HomeScreen(),
            AppRoutes.newsDetailsRouteName: (context) => const NewsDetailsScreen(),
          },
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,
        );
      },
    );
  }
}
