import 'package:dio/dio.dart';

import '../helper/crud.dart';
import '../models/productModel.dart';

class GetCategoriesByName {

  Future<List <ProductModel>>getCategoriesByName({required String catName})async{
    Crud crud=Crud();
    var res=await crud.get('https://fakestoreapi.com/products/category/$catName');
    List<ProductModel>productsOfCatName=[];
    res.map((e) => productsOfCatName.add(ProductModel.fromJson(e))).toList();
    print(productsOfCatName[0].rating.rate);
    return productsOfCatName;

  }


}