import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/shimmer_con.dart';
import 'package:ecommerce_major/views/detailsScreen/detailsScreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget productContainer({ required List<Map<String,dynamic>> chaniyaCholiList , required   bool isChaniyaCholiLoading}){
  return Builder(
      builder: (context) {
        return Container(

          padding: EdgeInsets.symmetric(horizontal: 8.w,vertical: 3.h),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),color: AppColors.white.withOpacity(0.90)),
          child: Column(
            children: [

          GridView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: chaniyaCholiList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
               crossAxisSpacing: 10,
                mainAxisExtent: 320.h
            ),
            itemBuilder: (BuildContext context, int index) {
            var product= chaniyaCholiList[index];
            return (isChaniyaCholiLoading)?shimmerCon():GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreen(product: chaniyaCholiList[index]),));
              },
              child: Container(

                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.90),
                  //border:BoxBorder.all(color: AppColors.white.withOpacity(0.10)),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [BoxShadow(color: AppColors.grey.withOpacity(0.13),blurRadius: 0.02,spreadRadius: 0.1)]
                ),
                child: Column(
                  children: [

                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: CachedNetworkImage(

                              imageUrl: product["thumb_image"],
                                  height: 300.h,
                              width: double.maxFinite,
                              fit: BoxFit.cover,
                            ),

                          ),
                        ),
                    SizedBox(height: 5.h,),
                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 5.0.w),
                      child: Text(product["name"],style: myTextStyle(fontsize: 14.sp,),textAlign: TextAlign.center,),
                    ),
                    SizedBox(height: 5.h,),
                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 5.0.w),
                      child: Text("₹ ${product["price"]}" ,style: myTextStyle(fontsize: 14.sp,),textAlign: TextAlign.center,),
                    ),
                    SizedBox(height: 5.h,),

                  ],
                ),
              ),
            );
          },
          )

            ],
          ),

        );
      }
  );
}