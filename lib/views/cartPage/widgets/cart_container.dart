import 'package:ecommerce_major/utils/assets.dart';
import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


Widget cartContainer({required String img,required ,required String text ,required String price}){
  return   Stack(
    children: [
      Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal:20.w,vertical: 13.h),
            child: Container(
              decoration: BoxDecoration(color: AppColors.white,borderRadius: BorderRadius.circular(10),boxShadow: [BoxShadow(color: AppColors.black.withOpacity(0.2),blurRadius: 6,spreadRadius: 0.4)]),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w,vertical: 6.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w,vertical: 6.h),
                      child: Container(
                        height: 100.h,
                        width: 100.w,
                        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(img),fit: BoxFit.cover),borderRadius: BorderRadius.circular(10),),
                      ),
                    ),
                    SizedBox(width: 10.w,),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(text,style: myTextStyle(fontweight: FontWeight.w400,fontsize: 18.sp),),
                          SizedBox(height: 3.h,),
                          Text(price,style: myTextStyle(fontweight: FontWeight.w400,fontsize: 16.sp),),
                          SizedBox(height: 3.h,),
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 3.w,vertical: 3.h),
                                decoration :BoxDecoration(borderRadius: BorderRadius.circular(10),color: AppColors.grey.withOpacity(0.20)),
                                child: Icon(Icons.add),
                              ),
                              SizedBox(width: 10.w,),
                              Text("1"),
                              SizedBox(width: 10.w,),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 3.w,vertical: 3.h),
                                decoration :BoxDecoration(borderRadius: BorderRadius.circular(10),color: AppColors.grey.withOpacity(0.20)),
                                child: Icon(Icons.remove),
                              ),

                            ],
                          )
                        ],
                      ),
                    ),


                  ],
                ),
              ),
            ),
          )
        ],
      ),
      Positioned(
          top: 18.h,
          right: 23.h,

          child: Icon(Icons.close,size: 23.sp,))
    ],
  );
}