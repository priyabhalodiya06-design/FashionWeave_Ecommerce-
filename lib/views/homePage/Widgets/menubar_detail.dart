import 'package:ecommerce_major/utils/assets.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/utils/helpers/aunthentication_helper.dart';
import 'package:ecommerce_major/views/HomePage/HomePage.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/menubar_row_details.dart';
import 'package:ecommerce_major/views/LoginPage/loginPage.dart';
import 'package:ecommerce_major/views/categoriesPage/categories_page.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

Widget menuBarDetails(){
  return Padding(
    padding: EdgeInsets.only(top: 150.h),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [

        Builder(
          builder: (context) {
            return InkWell(
                onTap: (){
                Navigator.pop(context);
              },
                child: menuBarRowDetail(img: AppAssets.home2, text: "Home"));
          }
        ),
        SizedBox(height: 10.h,),
        Divider(),
        SizedBox(height: 10.h,),
        Builder(
          builder: (context) {
            return InkWell(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => CategoriesPage(),));
              },
                child: menuBarRowDetail(img: AppAssets.categories, text: "categories"));
          }
        ),
        SizedBox(height: 10.h,),
        Divider(),
        SizedBox(height: 10.h,),
        InkWell(
            onTap: (){
              launchUrl(Uri.parse('https://www.whatsapp.com/channel/0029VbBCwL94IBhK81HVbV2j'));
            },
            child: menuBarRowDetail(img: AppAssets.community, text: "Join WhatsApp\n Community")),
        SizedBox(height: 10.h,),
        Divider(),
        SizedBox(height: 10.h,),
        menuBarRowDetail(img: AppAssets.contact_us, text: "Contact Us"),
        SizedBox(height: 10.h,),
        Divider(),
        SizedBox(height: 10.h,),
        menuBarRowDetail(img: AppAssets.contact_us, text: "About us"),
        SizedBox(height: 10.h,),
        Divider(),
        SizedBox(height: 10.h,),
        InkWell(
            onTap: (){
              SharePlus.instance.share(
                  ShareParams(text: 'https://play.google.com/store/apps/details?id=com.dazzle.fashion.india')
              );
            },
            child: menuBarRowDetail(img: AppAssets.share, text: "Share App")),
        SizedBox(height: 10.h,),
        Divider(),
        SizedBox(height: 10.h,),
        InkWell(
            onTap: (){
              launchUrl(Uri.parse('https://dazzlefashionindia.blogspot.com/2025/06/dazzle-fashion-privacy-policy.htm'));
            },
            child: menuBarRowDetail(img: AppAssets.privacy_policy, text: "Privacy Policy")),
        SizedBox(height: 10.h,),
        Divider(),
        SizedBox(height: 40.h,),
        Builder(
          builder: (context) {
            return InkWell(
                onTap: ()async{
                  await AuthenticationHelper.authenticationHelper.logout();
                  Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage(),));
                },
                child: menuBarRowDetail(img: AppAssets.logout, text: "LogOut "));
          }
        ),



       
      ],
    ),
  );
}