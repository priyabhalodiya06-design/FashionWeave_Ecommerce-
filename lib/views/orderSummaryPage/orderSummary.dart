import 'package:ecommerce_major/utils/assets.dart';
import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/views/addAddressPage/widgets/address_Container.dart';
import 'package:ecommerce_major/views/addressFormPage/addressFormPage.dart';
import 'package:ecommerce_major/views/cartPage/widgets/cart_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class OrderSummary extends StatefulWidget {
  const OrderSummary({super.key});

  @override
  State<OrderSummary> createState() => _OrderSummaryState();
}

class _OrderSummaryState extends State<OrderSummary> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.tranperent,

        title: Text("Order Summary",style: myTextStyle(fontsize: 20.sp,fontweight: FontWeight.w400,color: AppColors.black),),
          centerTitle: true,
      ),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w,),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 18.h,),
              Text("Delivery Address",style: myTextStyle(fontsize: 20.sp,color: AppColors.black,fontweight: FontWeight.w500),),
              SizedBox(height: 20.h,),
              addressDataCont(),
              SizedBox(height: 20.h,),
              Text("Order Details",style: myTextStyle(fontsize: 20.sp,color: AppColors.black,fontweight: FontWeight.w500),),
              SizedBox(height: 20.h,),

              Container(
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
                          decoration: BoxDecoration(image: DecorationImage(image: AssetImage(AppAssets.khadiKurti1),fit: BoxFit.cover),borderRadius: BorderRadius.circular(10),),
                        ),
                      ),
                      SizedBox(width: 10.w,),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("kurti",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 20.sp),),
                            SizedBox(height: 3.h,),
                            Text("price :\$1200",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 18.sp),),
                            SizedBox(height: 3.h,),
                            Text("quantity : 1",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 18.sp),),
                            SizedBox(height: 3.h,),

                          ],
                        ),
                      ),


                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h,),
              Container(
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
                          decoration: BoxDecoration(image: DecorationImage(image: AssetImage(AppAssets.jacketCholi4),fit: BoxFit.cover),borderRadius: BorderRadius.circular(10),),
                        ),
                      ),
                      SizedBox(width: 10.w,),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("jacket choli",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 20.sp),),
                            SizedBox(height: 3.h,),
                            Text("price :\$3800",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 18.sp),),
                            SizedBox(height: 3.h,),
                            Text("quantity : 2",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 18.sp),),
                            SizedBox(height: 3.h,),

                          ],
                        ),
                      ),


                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h,),




            ],
          ),
        ),
      ),
      bottomNavigationBar:
      Container(
        height: 200.h,
        decoration: BoxDecoration(borderRadius: BorderRadius.only(topLeft: Radius.circular(32),topRight: Radius.circular(32)),color: AppColors.grey.withOpacity(0.40)),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 30.h),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Total Amount : ",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 22.sp),),
                  Text("\$2000",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 20.sp),),
                ],
              ),
              SizedBox(height: 6.h,),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Delivery Charge : ",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 22.sp),),
                  Text("\$200",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 20.sp),),
                ],
              ),
              SizedBox(height: 10.h,),
              Container(
                width: double.maxFinite,
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.grey,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Text(
                    "Proceed to Payment",
                    style: myTextStyle(
                      color: AppColors.white,
                      fontsize: 15.sp,
                      fontweight: FontWeight.w600,
                    ),
                  ),

                ),
              ),

            ],
          ),
        ),

      ) ,
    );
  }
}
