import 'package:dio/dio.dart';
import 'package:storeapp/models/productModel.dart';

import '../helper/crud.dart';

class AllProductServices{


  Future<List<ProductModel>>getAllProduct()async{
    Crud crud=Crud();
    var res=await crud.get('https://fakestoreapi.com/products');
    List<ProductModel>products=[];
    res.map((e) => products.add(ProductModel.fromJson(e))).toList();
    print(products[5].rating.rate);
    return products;






  }

}