  import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_major/utils/assets.dart';
  import 'package:ecommerce_major/utils/colors.dart';
  import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/utils/helpers/firestore_helper.dart';
  import 'package:ecommerce_major/views/detailsScreen/Widgets/addToCart_Container.dart';
  import 'package:ecommerce_major/views/detailsScreen/Widgets/all_produc_details.dart';
  import 'package:flutter/cupertino.dart';
  import 'package:flutter/material.dart';
  import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

  class DetailsScreen extends StatefulWidget {
    final Map<String, dynamic> product;
    const DetailsScreen({Key? key, required this.product}) : super(key: key);
    @override
    State<DetailsScreen> createState() => _DetailsScreenState();
  }

  class _DetailsScreenState extends State<DetailsScreen> {
    bool isSelected = false;
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: Stack(
          children: [

        Stack(
        children: [
        CachedNetworkImage(
        imageUrl: widget.product['thumb_image'] ?? "",
          height: 450.h,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Positioned(
          left: 20.w,
          top: 60.h,
          child: Builder(
              builder: (context) {
                return GestureDetector(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(color: AppColors.white,shape: BoxShape.circle),
                    child: Icon(Icons.arrow_back_ios_new_sharp),
                  ),
                );
              }
          ),
        ),
        Positioned(
          right: 22.w,
          top: 40.h,
          child: GestureDetector(
            onTap: () async {

              String productId = widget.product['docId'];

              await FirestoreHelper.firestoreHelper
                  .toggleWishlist(productId: productId);

              setState(() {
                isSelected = !isSelected;
              });
            },
            child: (isSelected)?SvgPicture.asset(
              AppAssets.heart2,
              height: 30.h,
              color: AppColors.white,

            ):SvgPicture.asset(AppAssets.heart,
              height: 30.h,
              color: AppColors.white,

            ),
          ),
        )],
      ),


            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: MediaQuery.of(context).size.height * 0.50, // 65% screen
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: 10.w,
                      right: 10.w,
                      top: 10.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        AllProductDetails(
                          productName: widget.product['name'] ?? "",
                          price: widget.product['price'].toString(),
                          desc: widget.product['description'] ?? "",
                          Size1: "S",
                          Size2: "M",
                          Size3: "L",
                          color1: AppColors.lightpink,
                          color2: AppColors.black,
                        ),

                        SizedBox(height: 5.h),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 40.w),
                          child: addToCartCon(),
                        ),

                        SizedBox(height: 30.h),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
