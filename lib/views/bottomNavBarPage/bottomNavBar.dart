import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/views/HomePage/HomePage.dart';
import 'package:ecommerce_major/views/cartPage/cartPage.dart';
import 'package:ecommerce_major/views/searchPage/searchPage.dart';
import 'package:ecommerce_major/views/wishListPage/wishListPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ecommerce_major/utils/assets.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: Column(
            children: [
              Expanded(child: (count==1)?WishListPage():(count==2)?Homepage():(count==3)?SearchPage():(count==5)?CartPage():Homepage()),
            ],
          ),
          bottomNavigationBar: Stack(
            children: [
              Container(
                padding: EdgeInsets.only(
                  right: 20.w,
                  left: 20.w,
                  top: 20.h,
                  bottom: 10.h,
                ),
                height: 80.h,
                decoration: BoxDecoration(
                  color: AppColors.grey.withOpacity(0.50),
                  borderRadius: BorderRadius.only(
                    // topRight: Radius.circular(30),
                    // topLeft: Radius.circular(30),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: (){
                              setState(() {
                                count=0;
                              });
                            },
                            child: Column(
                              children: [
                                SvgPicture.asset(
                                  (count==0)?AppAssets.home2:AppAssets.home,
                                  height: 22.h,
                                  width: 20.w,
                                ),
                                SizedBox(height: 3.h),
                                Text("Home",style: myTextStyle(fontweight: (count==0)?FontWeight.w500:FontWeight.w400,fontsize: 12.sp),),
                              ],
                            ),
                          ),
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: (){
                              setState(() {
                                count=1;
                              });
                            },
                            child: Column(
                              children: [
                                SvgPicture.asset(
                                  (count==1)?AppAssets.heart2:AppAssets.heart,
                                  height: 22.h,
                                  width: 15.w,
                                ),
                                SizedBox(height: 3.h),
                                Text("WishList",style: myTextStyle(fontweight: (count==1)?FontWeight.w500:FontWeight.w400,fontsize: 12.sp),),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 50.w),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                        children: [
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: (){
                              setState(() {
                                count=3;
                              });
                            },
                            child: Column(
                              children: [
                                SvgPicture.asset(
                                  (count==3)?AppAssets.search2:AppAssets.search,
                                  height: 22.h,
                                  width: 20.w,
                                ),
                                SizedBox(height: 3.h),
                                Text("Search",style: myTextStyle(fontweight: (count==3)?FontWeight.w500:FontWeight.w400,fontsize: 12.sp)),
                              ],
                            ),
                          ),
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: (){
                              setState(() {
                                count=4;
                              });
                            },
                            child: Column(
                              children: [
                                SvgPicture.asset(
                                  (count==4)?AppAssets.setting2:AppAssets.settings,
                                  height: 22.h,
                                  width: 20.w,
                                ),
                                SizedBox(height: 3.h),

                                Text("Setting",style: myTextStyle(fontweight: (count==4)?FontWeight.w500:FontWeight.w400,fontsize: 12.sp)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          left: 160.w,
          bottom: 40.h,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: (){
              setState(() {
                count=5;
              });
            },
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.grey.withOpacity(0.70),
              ),
              child:  SvgPicture.asset(
                (count==5)?AppAssets.cart2:AppAssets.cart,
                height: 24.h,
                width: 20.w,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
