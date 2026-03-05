import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_major/utils/assets.dart';
import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/utils/helpers/firestore_helper.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/category_container.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/dynamic_banner.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/home_widgets.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/menubar_detail.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/searchBar.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/shimmer_con.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/trending_produ_container.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/whatsAppComm.dart';
import 'package:ecommerce_major/views/cartPage/cartPage.dart';
import 'package:ecommerce_major/views/choliPage/choli_page.dart';
import 'package:ecommerce_major/views/choliPage/widgets/dynamic_category.dart';
import 'package:ecommerce_major/views/detailsScreen/detailsScreen.dart';
import 'package:ecommerce_major/views/wishListPage/wishListPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';


class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  List<String> bannerImages = [];
  List<Map<String,dynamic>> categories = [];
  bool isBannerLoading = false;
  bool isCategoriesLoading = false;
  bool isChaniyaCholiLoading = false;
  bool isTrendingProduct = false;
  bool isDesignerCollection = false;
  List<Map<String,dynamic>> categoriesType = [];
  List<Map<String,dynamic>> trendingProduct = [];
  List<Map<String,dynamic>> designerColl = [];
  List<Map<String,dynamic>> chaniyaCholiList =[];

  initData() async {
    log("initData() called ✅");

    try {
      setState(() {
        isBannerLoading = true;
      });
      log("Calling fetchBanners()...");

      bannerImages =
      await FirestoreHelper.firestoreHelper.fetchBanners();

      setState(() {
        isBannerLoading = false;
      });

      log("fetchBanners() completed ✅");

    } catch (e) {
      log("Error in initData(): $e");
    }
  }

  initDataCategory() async {
    log("initDataCategory() called ✅");

    try {
      setState(() {
        isCategoriesLoading = true;
      });

      categories = await FirestoreHelper.firestoreHelper.fetchAllCategory();

      setState(() {
        isCategoriesLoading = false;
      });

      log("Categories Loaded: ${categories.length}");
    } catch (e) {
      log("Error in initDataCategory(): $e");
    }
  }
  initTrendingProduct() async {
    log("initTrendingProduct() called ✅");

    try {
      setState(() {
        isTrendingProduct = true;
      });

       trendingProduct =await FirestoreHelper.firestoreHelper.fetchAllTrendingProducts();

      setState(() {
        isTrendingProduct = false;
      });

      log("initTrendingProduct Loaded: ${trendingProduct.length}");
    } catch (e) {
      log("Error in initDataCategory(): $e");
    }
  }
  inintDesignerCollection() async {
    log("initTrendingProduct() called ✅");

    try {
      setState(() {
        isDesignerCollection = true;
      });

       designerColl =await FirestoreHelper.firestoreHelper.fetchDesignerCollection();

      setState(() {
        isDesignerCollection = false;
      });

      log("DesignerCollection Loaded: ${designerColl.length}");
    } catch (e) {
      log("Error in DesignerCollection(): $e");
    }
  }


  @override
  void initState() {
    log("initState() called ✅");

    super.initState();

    initData();
    initDataCategory();
    initTrendingProduct();
    inintDesignerCollection();

  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      drawer: Drawer(

        child: menuBarDetails(),
      ),
      backgroundColor: AppColors.white,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            surfaceTintColor: AppColors.tranperent,
            automaticallyImplyLeading: false,
            centerTitle: true,
          title: Text("FashionWeave",style: myTextStyle(fontsize: 20.sp),),
            leading: GestureDetector(
                onTap: (){
                  scaffoldKey.currentState?.openDrawer();
                },
                child: Icon(Icons.menu)),
          ),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h,),
            searchBar(),
            SizedBox(height: 20.h,),
           dynamicBanner(bannerImages: bannerImages,isBannerLoading:isBannerLoading),

            SizedBox(height: 40.h,),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 20.w),
              child: Text("Categories",style: myTextStyle(fontsize: 20.sp,fontweight: FontWeight.w500),),
            ),
            SizedBox(height: 20.h,),
           dynamicCategory(categories: categories, isCategoriesLoading: isCategoriesLoading),
            SizedBox(height: 40.h,),
           whatsAppCommunity(),

            SizedBox(height: 40.h,),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 20.w),
              child: Text("Trending Products",style: myTextStyle(fontsize: 20.sp,fontweight: FontWeight.w500),),
            ),
            SizedBox(height: 20.h,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SizedBox(
                height: 320.h,
                child: isTrendingProduct
                    ? ListView.builder(
                  scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (BuildContext context, int index) { return Padding(
                      padding:  EdgeInsets.only(right: 13.w),
                      child: shimmerCon(),
                    );
                },
                )
                    : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: trendingProduct.length,
                      itemBuilder: (context, index) {
                        final product = trendingProduct[index];

                        return Padding(
                          padding: EdgeInsets.only(right: 13.w),
                          child: trendingProdCont(
                            product: product,
                          ),
                        );
                      },
                    ),
              ),
            ),
            SizedBox(height: 20.h,),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 20.w),
              child: Text("Designer collection",style: myTextStyle(fontsize: 20.sp,fontweight: FontWeight.w500),),
            ),
            SizedBox(height: 20.h,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SizedBox(
                height: 320.h,
                child: isDesignerCollection
                    ? ListView.builder(
                  itemCount: 5,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (BuildContext context, int index) {
                      return Padding(
                        padding:  EdgeInsets.only(right: 13.0),
                        child: shimmerCon(),
                      ); },
                    )
                    : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: designerColl.length,
                      itemBuilder: (context, index) {
                        final product = designerColl[index];

                        return Padding(
                          padding: EdgeInsets.only(right: 13.w),
                          child: trendingProdCont(
                            product: product,
                          ),
                        );
                      },
                    ),
              ),
            ),
            SizedBox(height: 30.h,),




          ],
        ),
      ),
    );
  }
}
