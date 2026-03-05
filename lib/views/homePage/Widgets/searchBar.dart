import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/home_widgets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


Widget searchBar(){
  return  SizedBox(
    height: 45.h,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: TextField(
        cursorColor: AppColors.grey,
        decoration: InputDecoration(
          border: customTextFieldBorder(),
          focusedBorder: customTextFieldBorder(),
        enabledBorder: customTextFieldBorder(),
          hintText: "Search",
            hintStyle: myTextStyle(color: AppColors.black.withOpacity(0.40)),
          prefixIcon: Icon(Icons.search,color: AppColors.black.withOpacity(0.40),),
        ),
      ),
    ),
  );
}