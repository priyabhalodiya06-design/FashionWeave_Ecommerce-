import 'package:ecommerce_major/utils/assets.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

Widget menuBarRowDetail({required String img,required String text }){
  return Padding(
    padding: EdgeInsets.only(right: 20.w,left: 20.w),
    child: Row(
      children: [
        SvgPicture.asset(img,height: 20.h,width: 10.w,),
        SizedBox(width: 20.w,),
        Text(text,style: myTextStyle(fontweight: FontWeight.w400,fontsize: 16.sp),),
      ],
    ),
  );

}