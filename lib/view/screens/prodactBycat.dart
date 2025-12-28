import 'package:flutter/material.dart';

import '../../models/productModel.dart';
import '../../services/getCategoriesbyname.dart';

import '../widgets/customcardproduct.dart';

class ProductByCat extends StatelessWidget {
  final String catName;
  const ProductByCat({super.key, required this.catName});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
appBar: AppBar(
  backgroundColor: Colors.white,
  elevation: 0,
  title: Text("$catName",style: TextStyle(
      color: Colors.black,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  )),

),
      body: Padding(

        padding: const EdgeInsets.only(top: 20.0, left: 10, right: 10),
        child: FutureBuilder<List<ProductModel>>(
          future: GetCategoriesByName().getCategoriesByName(catName: catName),
          builder: (context,snapShot){
            if(snapShot.hasData){
              return  GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                clipBehavior: Clip.none,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.1,
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 6

                ), itemBuilder: (context,i){
                return CustomCardProduct(product: snapShot.data![i],);

              },
                itemCount: snapShot.data!.length,
              );
            }else{
              return Center(child:
              CircularProgressIndicator(),);
            }
          },
        ),
      ),
    );
  }
}
