import '../helper/crud.dart';
import '../models/productModel.dart';

class AddProduct {
  Crud crud=Crud();

  Future<ProductModel>updateporduct({required String id,required String title,required double price,required String description,required String category,required String image})async{
    Crud crud=Crud();
    var res=await crud.put(url: 'https://fakestoreapi.com/products/$id',data: {
      "title": title,
      "price": price,
      "description": description,
      "category": category,
      "image": image,
    });


    return ProductModel.fromJson(res);




  }
}