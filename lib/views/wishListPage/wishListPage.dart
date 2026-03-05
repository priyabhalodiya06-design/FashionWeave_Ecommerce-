import 'package:ecommerce_major/utils/assets.dart';
import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/views/wishListPage/widgets/wishList_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';



class WishListPage extends StatefulWidget {
  const WishListPage({super.key});

  @override
  State<WishListPage> createState() => _WishListPageState();
}

class _WishListPageState extends State<WishListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.tranperent,
          title: Text("WishList ",style: myTextStyle(fontsize: 24.sp,fontweight: FontWeight.w400,color: AppColors.black),),
        centerTitle: true,
        actions: [
          Image.asset(AppAssets.heartpng,height: 20.h,width: 20.w,color: AppColors.black,),
          SizedBox(width: 15.w,),
        ],
      ),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

        child: Column(
          children: [
            wishListContainer(img: AppAssets.gown5, prodName: "Stylish Gown", price: "\$ 1200", desc: "you can get your customized design in this outfit"),
            wishListContainer(img: AppAssets.khadiKurti1, prodName: "Khadi Kurti", price: "\$ 1000", desc: "you can get your customized design in this outfit"),
          ],
        ),
      ),


    );
  }
}
