import 'package:ecommerce_major/utils/assets.dart';
import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


Widget categoryContainer({required String text,required String img}){
  int count =0;
  return  Container(
    //padding: EdgeInsets.all(8),
    height: 50.h,
    width: 100.w,
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),image: DecorationImage(image: AssetImage(img),fit: BoxFit.cover,opacity: 0.60)),
    child: Center(child: Text(text,style: myTextStyle(fontsize: 16.sp,fontweight: FontWeight.w600),)),
    );
}