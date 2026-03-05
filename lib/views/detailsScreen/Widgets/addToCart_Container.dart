import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


Widget addToCartCon(){
  return  Container(
    padding: EdgeInsets.symmetric(vertical: 20.h),
    decoration: BoxDecoration(color:AppColors.grey,borderRadius: BorderRadius.circular(20),),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.shopping_bag_outlined,color: AppColors.white,size: 20.sp,),
        SizedBox(width: 7.w,),
        Text("Add To Cart",style: myTextStyle(fontweight: FontWeight.w600,color: AppColors.white,fontsize: 15.sp),)
      ],
    ),
  );
}