import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllProductDetails extends StatefulWidget {
  final String productName;
  final String price;
  final String desc;
  final String Size1;
  final String Size2;
  final String Size3;
  final Color color1;
  final Color color2;

  const AllProductDetails({
    Key? key,
    required this.productName,
    required this.price,
    required this.desc,
    required this.Size1,
    required this.Size2,
    required this.Size3,
    required this.color1,
    required this.color2,
  }) : super(key: key);

  @override
  State<AllProductDetails> createState() => _AllProductDetailsState();
}

class _AllProductDetailsState extends State<AllProductDetails> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.productName,
                    style: myTextStyle(
                        fontsize: 22.sp,
                        color: AppColors.grey,
                        fontweight: FontWeight.w600),
                  ),
                ),

              ],
            ),
            SizedBox(height: 6.h,),
            Text(
              "₹ ${widget.price}",
              style: myTextStyle(
                  fontsize: 25.sp,
                  color: AppColors.grey,
                  fontweight: FontWeight.w500),
            ),
            SizedBox(height: 7.h),
            Divider(),
            SizedBox(height: 20.h),

            Text(
              widget.desc,
              maxLines: isExpanded ? null : 3,
              overflow:
              isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
              style: myTextStyle(
                fontweight: FontWeight.w300,
                fontsize: 15.sp,
                color: AppColors.black,
              ),
            ),

            if (widget.desc.length > 80)
              GestureDetector(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Padding(
                  padding: EdgeInsets.only(top: 5.h),
                  child: Text(
                    isExpanded ? "Less" : "More",
                    style: myTextStyle(
                      fontsize: 14.sp,
                      color: AppColors.black,
                      fontweight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

            SizedBox(height: 40.h),

            Container(
              width: double.maxFinite,
              padding: EdgeInsets.only(
                  right: 20.h, left: 20.h, top: 35.w, bottom: 35.w),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColors.grey.withOpacity(0.30)),
              child: Column(
                children: [

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Select Size",
                          style: myTextStyle(
                              color: AppColors.black,
                              fontweight: FontWeight.w400)),
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 7.w, vertical: 2.h),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: AppColors.black)),
                            child: Text(widget.Size1),
                          ),
                          SizedBox(width: 8.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 7.w, vertical: 2.h),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: AppColors.black)),
                            child: Text(widget.Size2),
                          ),
                          SizedBox(width: 8.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 7.w, vertical: 2.h),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: AppColors.black)),
                            child: Text(widget.Size3),
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Select Color",
                          style: myTextStyle(
                              color: AppColors.black,
                              fontweight: FontWeight.w400)),
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 6.w, vertical: 3.h),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.black)),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12.w, vertical: 12.h),
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: widget.color1),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 6.w, vertical: 3.h),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.black)),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12.w, vertical: 12.h),
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: widget.color2),
                            ),
                          ),
                          SizedBox(width: 8.w),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }
}