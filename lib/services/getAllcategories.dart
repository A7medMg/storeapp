import 'package:dio/dio.dart';

import '../helper/crud.dart';

class AllCategoriesServices{

  Future<List <dynamic>>getAllCategories()async{
    Crud crud=Crud();
    List<dynamic> categories=await crud.get('https://fakestoreapi.com/products/categories');
    print(categories[0]);
    return categories;

  }
}