// Importing Cloud Firestore package to fetch data from Firestore database
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';


// Creating Helper class to manage Firestore operations
class FirestoreHelper {

  // Private constructor (Singleton pattern)
  FirestoreHelper._();

  // Creating single static instance of this class
  static final FirestoreHelper firestoreHelper =
  FirestoreHelper._();

  // Creating Firestore instance to access database
  final FirebaseFirestore _firestore = FirebaseFirestore.instanceFor(
    app: Firebase.app(),
    databaseId: "fashion-weave",
  );


  // Method to fetch banner data from Firestore
  Future<List<String>> fetchBanners() async {
    List<String> bannerList = [];

    try {
      CollectionReference collection =
      _firestore.collection("banners");

      QuerySnapshot snapshot = await collection.get();

      for (var doc in snapshot.docs) {
        var data = doc.data() as Map<String, dynamic>;

        if (data.containsKey("banner")) {
          bannerList.add(data["banner"]);
        }
      }

    } catch (e) {
      log("Error in fetchBanners: $e");
    }

    return bannerList;
  }


  // Future<void> fetchCategories() async {
  //   try{
  //     CollectionReference collection = _firestore.collection("categories");
  //     log("collection called : $collection" );
  //
  //     QuerySnapshot snapshot = await collection.get();
  //
  //     log("Total documents fetched : ${snapshot.docs.length}");
  //
  //     if(snapshot.docs.isEmpty){
  //       log("no docs fount in categories");
  //     }
  //
  //     for(int i =0; i< snapshot.docs.length; i++ ){
  //       log(" doc: $i");
  //
  //       var doc = snapshot.docs[i];
  //
  //         var data = doc.data();
  //         log("print data :$data");
  //         if(doc.data().toString().contains("category_type")){
  //
  //           log("it has category type");
  //           log("print value: ${doc['category_type']}");
  //
  //         }else
  //           {
  //             log("this field is not exist");
  //           }
  //
  //
  //     }
  //
  //   }
  //   catch(e, stackTrace){
  //         log("Error : $e");
  //         log("Error : $stackTrace");
  //   }
  // }

Future<void> fetchCategory() async{
    try{
      log("-------------- category data fetched-----------------");
    CollectionReference collection = _firestore.collection("categories");
    log("category logged : $collection");

    QuerySnapshot  snapshot = await collection.get();
    log("collection data get from collection");

    log("total documents fetched: ${snapshot.docs.length} ");

    if(snapshot.docs.isEmpty){
      log("collection does not have any data");
    }

    for(int i=0 ; i < snapshot.docs.length;i++){
      log("data from docs : $i");
     var doc = snapshot.docs[i];
     var data = doc.data();
     log("document data fetched :");

     log("print data : $data");
     if(doc.data().toString().contains("category_type")){
       log("it has category type");
       log("category_type : ${doc['category_type']}");

     }
     else
       {
         log("it does not has category type");
       }

    }

    }catch(e,stackTrace){
      log("error : $e");
      log("stackTrace : $stackTrace");

    }
}
// Future<void> fetchChaniyaCholi()async {
//     try{
//       log("-------------- chaniya choli data -----------------");
//       CollectionReference collection = _firestore.collection("categories").doc("choli").collection("chaniya_choli");
//       QuerySnapshot snapshot = await collection.get();
//
//       log("collection data : ${snapshot.docs.length}");
//       if(snapshot.docs.isEmpty)
//         {
//           log("collection data is empty");
//         }
//       for(int i=0;i<snapshot.docs.length;i++){
//         log("data count : $i");
//         var docs = snapshot.docs[i];
//         var data = docs.data();
//
//         log("data fetched : $data");
//
//
//
//       }
//
//
//     }
//         catch(e,stackTrace){
//         log("error : $e");
//         log("stackTrace : $stackTrace");
//         }
// }
Future<void> fetchCropTopCholi() async{
    try{
      log("-------------- crop top choli data -----------------");
      CollectionReference collection = _firestore.collection("categories").doc("choli").collection("croptop_choli");
      QuerySnapshot snapshot = await collection.get();

      log("collection data length: ${snapshot.docs.length}");

      if(snapshot.docs.isEmpty){
        log("collection documents is empty");
      }

      for(int i=0;i<snapshot.docs.length;i++){
        log("data count: $i");
        var docs = snapshot.docs[i];
        var data = docs.data();

        log("fetched data : $data");
      }

    }catch(e,stackTrace){
          log("error: $e");
          log("stackTrace: $stackTrace");

    }
}
Future<void> fetchAjrakhSaree()async{
    try{
      CollectionReference collection = _firestore.collection("categories").doc("sarees").collection("ajrakh_sarees");
      QuerySnapshot snapshot = await collection.get();

      log("length of collection data : ${snapshot.docs.length}");
      if(snapshot.docs.isEmpty){
        log("does not have any data ");
      }

      for(int i=0 ; i<snapshot.docs.length;i++){
        log("count : $i");

        var docs = snapshot.docs[i];
        var data = docs.data();

        log("print data : $data");

      }

    }catch(e,stackTrace){
      log("error: $e");
      log("stackTrace: $stackTrace");

    }
}

Future<List<Map<String,dynamic>>> fetchAllCategory() async{
    List<Map<String,dynamic>> categoryList = [];
    try{
      CollectionReference collection = _firestore.collection("categories");
      QuerySnapshot snapshot = await collection.get();

      for(var doc in snapshot.docs){
        var data = doc.data() as Map<String,dynamic>;

        categoryList.add(doc.data() as Map<String,dynamic>);
      }

    }catch(e){
      log("Error in fetchCategories: $e");

    }
    return categoryList;
}

  Future<List<Map<String, dynamic>>> fetchProduct({
    required String categoryDoc,
    required String subCollection,
  }) async {
    List<Map<String, dynamic>> productList = [];

    try {
      log("FIRESTORE REQUEST: Accessing categories/$categoryDoc/$subCollection");

      QuerySnapshot snapshot = await _firestore
          .collection("categories")
          .doc(categoryDoc.toLowerCase())
          .collection(subCollection)
          .get();

      log("FIRESTORE RESPONSE: Found ${snapshot.docs.length} documents in $subCollection");

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        data["docId"] = doc.id;

        productList.add(data);
        log("DATA PARSED: Added product ID ${doc.id}");
      }

    } catch (e) {
      log("FIRESTORE ERROR: Failed to fetch products from $subCollection. Error: $e");
    }

    return productList;
  }

  Future<List<Map<String, dynamic>>> fetchAllTrendingProducts() async {
    List<Map<String, dynamic>> trendingList = [];

    try {
      QuerySnapshot categorySnapshot =
      await _firestore.collection("categories").get();

      for (var categoryDoc in categorySnapshot.docs) {

        String mainCategory = categoryDoc.id;

        List<dynamic> subCollections =
            categoryDoc["category_type"] ?? [];

        for (String subColl in subCollections) {

          QuerySnapshot productSnapshot = await _firestore
              .collection("categories")
              .doc(mainCategory)
              .collection(subColl)
              .where("isTrending", isEqualTo: true)
              .get();

          for (var product in productSnapshot.docs) {
            Map<String, dynamic> data =
            product.data() as Map<String, dynamic>;

            data["docId"] = product.id;
            data["mainCategory"] = mainCategory;
            data["subCategory"] = subColl;

            trendingList.add(data);

          }
        }
      }
    } catch (e) {
      log("Trending Fetch Error: $e");
    }

    return trendingList;
  }

  Future<List<Map<String,dynamic>>> fetchDesignerCollection() async {
    List<Map<String,dynamic>> designerCollection = [];
        try{

          QuerySnapshot categorySnapShot = await _firestore.collection("categories").get();

          for(var categoryDoc in categorySnapShot.docs){

            var mainDocument = categoryDoc.id;
            List<dynamic> subCollections = categoryDoc['category_type'];

            for(var subColl in subCollections){
                  QuerySnapshot productSnapshot =
                  await _firestore.collection("categories").
                  doc(mainDocument).collection(subColl).
                  where("isDesignerCollection",isEqualTo: true).
                  get();

                  for(var product in productSnapshot.docs){
                    Map<String,dynamic> data = product.data() as  Map<String,dynamic>;

                    designerCollection.add(data);

                  }
            }

          }

        }catch(e){
          log("designer collection Fetch Error : $e");
        }
        return designerCollection;
  }

  // Future<List<String>> fetchOnboardScreen() async{
  //     List<String> fetchOnboardScreen=[];
  //     try{
  //         CollectionReference collection = await _firestore.collection("onBoardScreen")=
  //     }catch(e){
  //       log("Cant load onBoardDetail : $e");
  //     }
  // }
  Future<void> toggleWishlist({
    required String productId,
  }) async {
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;

      DocumentReference wishlistRef = _firestore
          .collection("users")
          .doc(uid)
          .collection("wishlist")
          .doc("myWishlist"); // single document

      DocumentSnapshot snapshot = await wishlistRef.get();

      if (snapshot.exists) {
        List<dynamic> productIds = snapshot["productIds"] ?? [];

        if (productIds.contains(productId)) {
          await wishlistRef.update({
            "productIds": FieldValue.arrayRemove([productId])
          });
        } else {
          await wishlistRef.update({
            "productIds": FieldValue.arrayUnion([productId])
          });
          log("Wishlist Updated for product: $productId");
        }
      } else {
        // Create new wishlist document
        await wishlistRef.set({
          "productIds": [productId]
        });
      }

    } catch (e) {
      log("Wishlist Error: $e");
    }
  }


}




