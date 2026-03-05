import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


Widget addressDataCont(){
  return    Container(
    width: double.maxFinite,
    decoration: BoxDecoration(color: AppColors.white,borderRadius: BorderRadius.circular(10),boxShadow: [BoxShadow(color: AppColors.black.withOpacity(0.2),blurRadius: 6,spreadRadius: 0.4)]),
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w,vertical: 10.h),

      child:  Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("name",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 20.sp),),
          SizedBox(height: 3.h,),
          Text("Mobile Number",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 18.sp),),
          SizedBox(height: 3.h,),
          Text("Address line 1",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 18.sp),),
          SizedBox(height: 3.h,),
          Text("city",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 18.sp),),
          SizedBox(height: 3.h,),
          Text("State",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 18.sp),),
          SizedBox(height: 3.h,),
          Text("Pin code",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 18.sp),),
          SizedBox(height: 3.h,),

        ],
      ),

    ),
  );
}