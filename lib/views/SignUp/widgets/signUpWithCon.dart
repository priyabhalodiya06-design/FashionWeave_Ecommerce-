import 'package:ecommerce_major/utils/assets.dart';
import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/views/LoginPage/loginPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


Widget signUpWithCon({required String text,required String hasaccount,required text2}){
  return Container(
    child: Column(
      children: [
        Text(text,style: myTextStyle(fontweight: FontWeight.w300,fontsize: 12.sp),),
        SizedBox(height: 20.h,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppAssets.facebook,height: 60.h,width: 45.w,),
            SizedBox(width: 13.w),
            Image.asset( AppAssets.google,height: 60.h,width: 45.w,),
            SizedBox(width: 13.w),
            Image.asset(AppAssets.apple_logo,height: 60.h,width: 45.w,),
          ],
        ),
        SizedBox(height: 15.h,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(hasaccount,style: myTextStyle(fontsize: 12.sp,fontweight: FontWeight.w300),),
            Builder(
              builder: (context) {
                return GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) =>LoginPage(),));
                    },
                    child: Text(text2,style: myTextStyle(color: AppColors.red,fontweight: FontWeight.w300,fontsize: 14.sp),));
              }
            ),
          ],
        ),
      ],
    ),
  );

}