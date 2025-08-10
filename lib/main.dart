import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:test_app/ui/home/home_view.dart';
import 'package:test_app/ui/view/shopping_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          theme: ThemeData(
            // primaryColorDark:
            //brightness: Brightness.light,
          ),
          debugShowCheckedModeBanner: false,
          home: ShoppingView(),
        );
      },
    );
  }
}
