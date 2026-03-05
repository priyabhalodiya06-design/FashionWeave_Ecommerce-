import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/views/addAddressPage/addAddressPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


Widget proceedToCheckoutCont({required String amount}){
  return Container(
    height: 160.h,
    decoration: BoxDecoration(borderRadius: BorderRadius.only(topLeft: Radius.circular(32),topRight: Radius.circular(32),),color: AppColors.grey.withOpacity(0.40),),
    child: Column(
      children: [
        Padding(
           padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 30.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total Amount : ",style: myTextStyle(fontweight: FontWeight.w500,fontsize: 22.sp),),
              Text(amount,style: myTextStyle(fontweight: FontWeight.w400,fontsize: 20.sp),)
            ],
          ),
        ),
        Builder(
          builder: (context) {
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => AddAddressPage(),));
              },
              child: Container(
                width: double.maxFinite,
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                padding: EdgeInsets.symmetric(vertical: 15.h),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),color: AppColors.grey),
                child: Center(child: Text("Proceed To Checkout",style: myTextStyle(color: AppColors.white,fontweight: FontWeight.w600,fontsize: 16.sp),)),
              ),
            );
          }
        )
      ],
    ),

  );
}