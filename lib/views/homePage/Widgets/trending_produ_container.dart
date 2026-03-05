import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_major/utils/assets.dart';
import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/shimmer_con.dart';
import 'package:ecommerce_major/views/detailsScreen/detailsScreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget trendingProdCont({
  required Map<String, dynamic> product,
}) {

  return Builder(
    builder: (context) {
      return InkWell(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreen(product: product,

          ),));
        },
        child: Container(
          width: 160.w,
          padding: EdgeInsets.symmetric(horizontal: 8.w,vertical: 3.h),
          decoration: BoxDecoration(
              color: AppColors.white.withOpacity(0.90),

              borderRadius: BorderRadius.circular(10),
              boxShadow: [BoxShadow(color: AppColors.grey.withOpacity(0.13),blurRadius: 0.02,spreadRadius: 0.1)]
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: CachedNetworkImage(

                      imageUrl: product["thumb_image"] ?? "",
                      height: 230.h,
                      width: 150.w,
                      fit: BoxFit.cover,

                      placeholder: (context, url) => shimmerCon(),
                      errorWidget: (context, url, error) => Container(
                        height: 230.h,
                        width: 150.w,
                        color: Colors.grey.shade200,
                        child: Icon(
                          Icons.image_not_supported,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 10.h,
                    right: 10.w,
                    child: Image.asset(
                      AppAssets.heartpng,
                      color: AppColors.white,
                      height: 18.h,
                      width: 20.w,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6.h),
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 5.0.w),
                child: Text(
                  product["name"] ?? "",
                  style: myTextStyle(
                    fontweight: FontWeight.w400,
                    fontsize: 14.sp,),
                textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                "₹ ${product["price"] ?? ""}",
                style: myTextStyle(
                  fontweight: FontWeight.w600,
                  fontsize: 14.sp,
                ),
              ),
            ],
          ),
        ),
      );
    }
  );
}


