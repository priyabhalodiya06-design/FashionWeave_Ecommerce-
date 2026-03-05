import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/searchBar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.tranperent,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text("FashionWeave",style: myTextStyle(fontsize: 20.sp),),
        leading: Icon(Icons.menu),
      ),
      body: Column(
        children: [
          SizedBox(height: 20.h,),
          searchBar(),
        ],
      ),
    );
  }
}
