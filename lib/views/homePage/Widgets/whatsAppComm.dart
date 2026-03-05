import 'package:ecommerce_major/utils/assets.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';

Widget whatsAppCommunity(){
  return  InkWell(
    onTap: (){
      launchUrl(Uri.parse('https://www.whatsapp.com/channel/0029VbBCwL94IBhK81HVbV2j'));
    },
    child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 15.h),
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(18),color: Colors.green.withOpacity(0.60)),
        child: Center(
          child: Row(
            children: [
              SvgPicture.asset(AppAssets.whatsapp,height: 22.h,),
              SizedBox(width: 5.w,),
              Text("Join to Whatsapp Community",style: myTextStyle(fontsize: 17.sp,fontweight: FontWeight.w500),),
            ],
          ),
        )),
  );
}