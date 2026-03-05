import 'package:ecommerce_major/utils/assets.dart';
import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/views/detailsScreen/detailsScreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


Widget wishListContainer({required String img,required String prodName,required String price,required String desc}){
  return  Stack(
    children: [
      Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal:18.w,vertical: 13.h),
            child: Container(
              decoration: BoxDecoration(color: AppColors.white,borderRadius: BorderRadius.circular(10),boxShadow: [BoxShadow(color: AppColors.black.withOpacity(0.2),blurRadius: 6,spreadRadius: 0.4)]),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w,vertical: 15.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      height: 150.h,
                      width: 130.w,
                      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(img),fit: BoxFit.fill),borderRadius: BorderRadius.circular(10),),
                    ),
                    SizedBox(width: 10.w,),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(prodName,style: myTextStyle(fontweight: FontWeight.w400,fontsize: 19.sp),),
                          SizedBox(height: 3.h,),
                          Text(price,style: myTextStyle(fontweight: FontWeight.w400,fontsize: 17.sp),),

                          SizedBox(height: 3.h,),
                          Text(desc,style: myTextStyle(fontweight: FontWeight.w200,fontsize: 12),),
                          Center(
                            child: Builder(
                              builder: (context) {
                                return GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: (){
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreen(product: {},),));
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 12.w,vertical: 6.h),
                                    decoration: BoxDecoration(color: AppColors.black.withOpacity(0.50),borderRadius: BorderRadius.circular(10)),
                                    child: Text("View",style: myTextStyle(fontsize: 17,fontweight: FontWeight.w600,color: AppColors.white),),
                                  ),
                                );
                              }
                            ),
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

          child: Icon(Icons.close,size: 23,))
    ],
  );
}