import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/utils/helpers/firestore_helper.dart';
import 'package:ecommerce_major/views/choliPage/choli_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {

  List<Map<String, dynamic>> categories = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchCategories();
  }

  fetchCategories() async {
    setState(() => isLoading = true);

    categories =
    await FirestoreHelper.firestoreHelper.fetchAllCategory();

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: EdgeInsets.all(20.w),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate:
          SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20.w,
            mainAxisSpacing: 20.h,
            childAspectRatio: 1.2,
          ),
          itemBuilder: (context, index) {

            final category = categories[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CholiPage(
                      bgImage: category['bg_img'],
                      categoryName:
                      category['category'].toString(),
                      categoryTypes:
                      category['category_type'] ?? [],
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [

                    // Background Image
                    ClipRRect(
                      borderRadius:
                      BorderRadius.circular(12),
                      child: CachedNetworkImage(
                        imageUrl: category['bg_img'],
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        placeholder: (context, url) =>
                            Container(
                              color: Colors.grey.shade200,
                            ),
                      ),
                    ),

                    // Dark overlay
                    Container(
                      decoration: BoxDecoration(
                        borderRadius:
                        BorderRadius.circular(12),
                        color: Colors.black.withOpacity(0.4),
                      ),
                    ),

                    // Category Name
                    Center(
                      child: Text(
                        category['category'],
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
            );
          },
        ),
      ),
    );
  }
}