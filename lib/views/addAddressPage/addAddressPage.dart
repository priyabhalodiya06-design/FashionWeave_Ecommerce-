import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/views/addAddressPage/widgets/address_Container.dart';
import 'package:ecommerce_major/views/addressFormPage/addressFormPage.dart';
import 'package:ecommerce_major/views/orderSummaryPage/orderSummary.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddAddressPage extends StatefulWidget {
  const AddAddressPage({super.key});

  @override
  State<AddAddressPage> createState() => _AddAddressPageState();
}

class _AddAddressPageState extends State<AddAddressPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text("CheckOut ",style: myTextStyle(fontsize: 24.sp),),
        centerTitle: true,
        actions: [
          Icon(Icons.location_on_outlined),
          SizedBox(width: 15.w,),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w,),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 18.h,),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Delivery Address",style: myTextStyle(fontsize: 20.sp,color: AppColors.black,fontweight: FontWeight.w600),),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => AddressFormPage(),));
                    },
                    child: Icon(Icons.edit_outlined)),
              ],
            ),
            SizedBox(height: 20.h,),
           addressDataCont(),
            SizedBox(height: 30.h,),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) =>OrderSummary()));
              },
              child: Container(
                width: double.maxFinite,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.grey,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Text(
                    "Place Order",
                    style: myTextStyle(
                      color: AppColors.white,
                      fontsize: 15.sp,
                      fontweight: FontWeight.w600,
                    ),
                  ),

                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
