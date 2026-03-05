import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_major/utils/assets.dart';
import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/utils/helpers/firestore_helper.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/product_container.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/shimmer_con.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';


class CholiPage extends StatefulWidget {
  final String bgImage;
  final String categoryName;

  final List<dynamic> categoryTypes;

  const CholiPage({
    super.key,
    required this.bgImage,

    required this.categoryName,
    required this.categoryTypes,

  });



  @override
  State<CholiPage> createState() => _CholiPageState();

}

class _CholiPageState extends State<CholiPage> {
  String formatCategoryName(String text) {
    return text
        .split('_')                          // Split by underscore
        .map((word) =>
    word[0].toUpperCase() + word.substring(1)) // Capitalize first letter
        .join(' ');                          // Join with space
  }
  bool isBgImageLoading = false;
  List<Map<String,dynamic>> chaniyaCholiList =[];
  bool isChaniyaCholiLoading = false;
  int count=0;
  @override
  void initState() {
    super.initState();
    if (widget.categoryTypes.isNotEmpty) {
      log("INITIAL FETCH: Triggering first category: ${widget.categoryTypes[0]}");
      initDataFetch(subCollection: widget.categoryTypes[0].toString());
    } else {
      log("INITIAL FETCH WARNING: categoryTypes list is empty!");
    }
  }


  initDataFetch({required String subCollection}) async {
    try {
      log("FETCH START: Requesting subCollection -> '$subCollection' for categoryDoc -> '${widget.categoryName}'");

      setState(() {
        isChaniyaCholiLoading = true;
      });

      chaniyaCholiList = await FirestoreHelper.firestoreHelper.fetchProduct(
          categoryDoc: widget.categoryName,
          subCollection: subCollection
      );

      // 🔥 LOG: Check the results of the list
      log("FETCH SUCCESS: Received ${chaniyaCholiList.length} products for $subCollection");

      setState(() {
        isChaniyaCholiLoading = false;
      });
    } catch (e) {
      log("FETCH ERROR in initDataFetch: $e");
      setState(() {
        isChaniyaCholiLoading = false;
      });
    }
  }
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [


          Column(
            children: [
              Stack(
                children: [
                  // Background Image with Shimmer
                  CachedNetworkImage(
                    imageUrl: widget.bgImage,
                    height: 500.h,
                    width: double.maxFinite,
                    fit: BoxFit.cover,
                    // This is triggered while the image is downloading
                    placeholder: (context, url) => Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      child: Container(
                        height: 500.h,
                        width: double.maxFinite,
                        color: Colors.white,
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      height: 500.h,
                      color: Colors.grey.shade200,
                      child: const Icon(Icons.broken_image, size: 50),
                    ),
                  ),

                  // Back Button Overlay
                  Positioned(
                    left: 20.w,
                    top: 60.h,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle
                        ),
                        child: const Icon(Icons.arrow_back_ios_new_sharp),
                      ),
                    ),
                  ),
                ],
              ),

            ],
          ),
          // Positioned(
          //   top: 300.h,
          //   left: 0.w,
          //   right: 0.w,
          //   bottom: 0.h,
          //   child: Container(
          //     padding: EdgeInsets.only(left: 10.w,right: 10.w,top: 30.h),
          //
          //     decoration: BoxDecoration(color: AppColors.white,borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30))),
          //     child: Column(
          //
          //       children: [
          //         SingleChildScrollView(
          //           scrollDirection: Axis.horizontal,
          //           child: Row(
          //             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          //             children: [
          //               GestureDetector(
          //                 behavior: HitTestBehavior.opaque,
          //                 onTap: (){
          //                   setState(() {
          //                     count=0;
          //                   });
          //                 },
          //                 child:  Container(
          //                   padding: EdgeInsets.all(10),
          //                   decoration: BoxDecoration(color: (count ==0)?AppColors.grey:AppColors.grey.withOpacity(0.13),borderRadius: BorderRadius.circular(10),),
          //                   child: Text("Ghagra Choli",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 13.sp,color: (count==0)?AppColors.white:AppColors.black),),
          //                 ),),
          //               SizedBox(width: 10,),
          //               GestureDetector(
          //                 onTap: (){
          //                   setState(() {
          //                     count=1;
          //                   });
          //                 },
          //                 child:  Container(
          //                   padding: EdgeInsets.all(10),
          //                   decoration: BoxDecoration(color: (count ==1)?AppColors.grey:AppColors.grey.withOpacity(0.13),borderRadius: BorderRadius.circular(10),),
          //                   child: Text("Chaniya choli",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 13.sp,color: (count==1)?AppColors.white:AppColors.black),),
          //                 ),),
          //               SizedBox(width: 10,),
          //
          //               GestureDetector(
          //                 onTap: (){
          //                   setState(() {
          //                     count=2;
          //                   });
          //                 },
          //                 child: Container(
          //                   padding: EdgeInsets.all(10),
          //                   decoration: BoxDecoration(color: (count ==2)?AppColors.grey:AppColors.grey.withOpacity(0.13),borderRadius: BorderRadius.circular(10),),
          //                   child: Text("Crop-Top Choli",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 13.sp,color: (count==2)?AppColors.white:AppColors.black),),
          //                 ),),
          //               SizedBox(width: 10,),
          //               GestureDetector(
          //                 onTap: (){
          //                   setState(() {
          //                     count=3;
          //                   });
          //                 },
          //                 child:  Container(
          //                   padding: EdgeInsets.all(10),
          //                   decoration: BoxDecoration(color: (count ==3)?AppColors.grey:AppColors.grey.withOpacity(0.13),borderRadius: BorderRadius.circular(10),),
          //                   child: Text("Jacket Choli",style: myTextStyle(fontweight: FontWeight.w400,fontsize: 13.sp,color: (count==3)?AppColors.white:AppColors.black),),
          //                 ),),
          //             ],
          //           ),
          //         ),
          //         SizedBox(height: 20,),
          //         Expanded(
          //           child: SingleChildScrollView(
          //             child: (count==0)?chaniyaCholi():(count==1)?cropTopCholi():(count==2)?ghaghraCholi():(count==3)?jacketCholi():ghaghraCholi(),
          //           ),
          //         ),
          //
          //
          //       ],
          //     ),
          //   ),
          // ),
          Positioned(
            top: 300.h,
            left: 0, right: 0, bottom: 0,
            child: Container(
              padding: EdgeInsets.only(left: 5.w, right: 5.w, top: 30.h),
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              ),
              child: Column(
                children: [

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(widget.categoryTypes.length, (index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: GestureDetector(
                            onTap: () {
                              initDataFetch(subCollection: widget.categoryTypes[index].toString());
                              setState(() => count = index);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: (count == index) ? AppColors.grey : AppColors.grey.withOpacity(0.13),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                formatCategoryName(widget.categoryTypes[index].toString(),
                                ),
                                style: myTextStyle(
                                  fontweight: FontWeight.w400,
                                  fontsize: 13.sp,
                                  color: (count == index) ? AppColors.white : AppColors.black,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                   SizedBox(height: 20),
                  Expanded(
                    child: SingleChildScrollView(child: productContainer(chaniyaCholiList: chaniyaCholiList, isChaniyaCholiLoading: isChaniyaCholiLoading)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}




