
import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/foundation.dart';
import 'package:todo_app_ajijulhoque/data/dummy_data/dummy_brands.dart';
// import 'package:todo_app_ajijulhoque/data/dummy_data/dummy_product.dart';
import 'package:todo_app_ajijulhoque/data/models/brand_model.dart';
import 'package:todo_app_ajijulhoque/data/models/todo_model.dart';
// import 'package:todo_app_ajijulhoque/data/models/category_model.dart';


class StoreRepository {

  final FirebaseFirestore _firestore= FirebaseFirestore.instance;

  Future<void> createNewBrand()async{

    try{
      for(var brand in dummyBrands){
        await _firestore.collection("brands").add(brand.toJson());
      }
    }catch(e){
      throw Exception(e);
    }
  }



  // Future<void> createNewProduct()async{

  //   try{
  //     for(var product in dummyProducts){
  //       final ref= await _firestore.collection("products").add(product.toJson());
  //       // final ref = await _firestore.collection("products").doc();
  //       await ref.update({
  //         'product_id': ref.id, // Store document ID inside Firestore
  //       });
  //     }
  //   }catch(e){
  //     throw Exception(e);
  //   }
  // }



    Future<List<BrandModel>> fetchBrands() async {
      final List<BrandModel> brandList = [];
      final brandsSnapshot = await _firestore.collection("brands").get();

      try {
        for (var brand in brandsSnapshot.docs) {
          brandList.add(BrandModel.fromJson(brand.data()));
        }
      } catch (e) {
        throw Exception(e);
      }

      return brandList;
    }


Future<List<TodoModel>> fetchTodos() async {
      final List<TodoModel> brandList = [];
      final brandsSnapshot = await _firestore.collection("brands").get();

      try {
        for (var brand in brandsSnapshot.docs) {
          brandList.add(TodoModel.fromJson(brand.data()));
        }
      } catch (e) {
        throw Exception(e);
      }

      return brandList;
    }


  Future<void> fetchAllCategory()async{}

  // Future<CategoryModel?> fetchSingleCategory(String categoryId)async{

  //   try {
  //     final data = await _firestore.collection("category").doc(categoryId).get();
  //     if(data.data() != null){
  //       final category = CategoryModel.fromJson(data.data()!);
  //       return category;
  //     }
  //     else {
  //       return null;
  //     }
  //   } catch (e) {
  //     throw Exception(e);
  //   }

  // }
  }
