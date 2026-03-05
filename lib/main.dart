import 'package:ecommerce_major/firebase_options.dart';
import 'package:ecommerce_major/views/SignUp/signup.dart';
import 'package:ecommerce_major/views/bottomNavBarPage/bottomNavBar.dart';
import 'package:ecommerce_major/views/onBoardScreenPage/onBoardScreen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(

  designSize: const Size(375, 844),
minTextAdapt: true,
splitScreenMode: true,
      builder: (context, child) => MaterialApp(
          debugShowCheckedModeBanner: false,
        home: OnBoardScreen(),
      
      ),
    );
  }
}
