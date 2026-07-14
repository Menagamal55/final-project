import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project4/core/routing/route_generator.dart';
import 'package:project4/core/themes/theme_data.dart';
import 'package:project4/core/utils/service_locator.dart';
import 'package:project4/feature/home/presentation/cubit/products_cubit.dart';
import 'package:project4/feature/home/presentation/views/home_screen.dart';

void main() {
  runApp(
    ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppThemes.lightTheme,
          home: const HomeScreen(),
        );
      },
    ),
  );
}