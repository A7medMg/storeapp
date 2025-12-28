import '../helper/crud.dart';
import '../models/productModel.dart';

class AddProduct {
  Crud crud=Crud();

  Future<ProductModel>addporduct({required String title,required double price,required String description,required String category,required String image})async{
    Crud crud=Crud();
    var res=await crud.post(url: 'https://fakestoreapi.com/products',data: {
      "title": title,
      "price": price,
      "description": description,
      "category": category,
      "image": image,
    });


    return ProductModel.fromJson(res);




  }
}