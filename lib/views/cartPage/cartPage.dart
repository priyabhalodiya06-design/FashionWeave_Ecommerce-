import 'package:ecommerce_major/utils/assets.dart';
import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/views/cartPage/widgets/cart_container.dart';
import 'package:ecommerce_major/views/cartPage/widgets/proceedToCheckout_Con.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.tranperent,
        title: Text("Your Cart", style: myTextStyle(fontsize: 24.sp,fontweight: FontWeight.w400,color: AppColors.black),),
        centerTitle: true,
        actions: [
          Icon(Icons.shopping_cart_outlined),
          SizedBox(width: 15.w,),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 6.h,),
            cartContainer(img: AppAssets.gown5, text: "Flared Gown", price: "\$ 2000"),
            cartContainer(img: AppAssets.jumpsuit6, text: "Jump Suit", price: "\$ 2500"),
            cartContainer(img: AppAssets.jacketCholi4, text: "Choli with Jacket", price: "\$ 4500"),
            cartContainer(img: AppAssets.jacketCholi4, text: "Choli with Jacket", price: "\$ 4500"),
            cartContainer(img: AppAssets.jacketCholi4, text: "Choli with Jacket", price: "\$ 4500"),


          ],
        ),
      ),
      bottomNavigationBar: proceedToCheckoutCont(amount: "\$3000"),
    );
  }
}
