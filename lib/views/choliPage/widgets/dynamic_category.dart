import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/shimmer_con.dart';
import 'package:ecommerce_major/views/choliPage/choli_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

Widget dynamicCategory({required List<Map<String,dynamic>> categories ,
required bool isCategoriesLoading,

}){
  return  Padding(
    padding:  EdgeInsets.symmetric(horizontal: 15.w),
    child: SizedBox(
      height: 80.h,
      child: (isCategoriesLoading)?
      ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        itemBuilder: (context, index) {
          return shimmerCon();
        },):
      Padding(
        padding:  EdgeInsets.symmetric(horizontal: 10.w),
        child: SizedBox(
          height:  80.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) {
              var category = categories[index];
              return  GestureDetector(
                onTap: (){
                  var categoryMap = categories[index] as Map<String, dynamic>;

                  String categoryName = categoryMap['category'].toString();


                  if (categoryName == "Choli") {
                    Navigator.push(

                      context,
                      MaterialPageRoute(builder: (_) => CholiPage(bgImage: categoryMap['bg_img'], categoryTypes: categoryMap['category_type']??[], categoryName: categoryName,

                      )),
                    );
                  }
                  else if (categoryName == "Khadi") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CholiPage(bgImage: categoryMap['bg_img'], categoryTypes: categoryMap['category_type']??[], categoryName: categoryName,

                      )),
                    );
                  }else if (categoryName == "Kurti") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CholiPage(bgImage: categoryMap['bg_img'], categoryTypes: categoryMap['category_type']??[], categoryName: categoryName,

                      )),
                    );
                  }else if (categoryName == "Sarees") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CholiPage(bgImage: categoryMap['bg_img'], categoryTypes: categoryMap['category_type']??[], categoryName: categoryName,

                      )),
                    );
                  }else if (categoryName == "Westerns") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CholiPage(bgImage: categoryMap['bg_img'], categoryTypes: categoryMap['category_type']??[], categoryName: categoryName,

                      )),
                    );
                  }else if (categoryName == "Designer Saree") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CholiPage(bgImage: categoryMap['bg_img'], categoryTypes: categoryMap['category_type']??[], categoryName: categoryName,

                      )),
                    );
                  }
                },
                child: Padding(
                  padding: EdgeInsets.only(right: 10.w),
                  child: Container(
                    height: 80.h,
                    width: 120.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Stack(
                      children: [

                        //  Background Image (Low Opacity)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: CachedNetworkImage(
                            imageUrl: category['bg_img'],
                            height: 80.h,
                            width: 120.w,
                            fit: BoxFit.cover,

                            // Image loading shimmer
                            placeholder: (context, url) =>
                                Shimmer.fromColors(
                                  baseColor: Colors.grey.shade300,
                                  highlightColor: Colors.grey.shade100,
                                  child: Container(
                                    height: 80.h,
                                    width: 120.w,
                                    color: Colors.white,
                                  ),
                                ),

                          ),
                        ),


                        Container(
                          height: 120.h,
                          width: 120.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.black.withOpacity(0.4),
                          ),
                        ),


                        Center(
                          child: Text(
                            categories[index]['category'],
                            textAlign: TextAlign.center,
                            style: myTextStyle(
                              fontsize: 16.sp,
                              fontweight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );

            },),
        ),
      ),
    ),
  );
}