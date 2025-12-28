
import 'package:flutter/material.dart';

import '../../models/cart.dart';
import '../../models/fave.dart';
import '../../models/productModel.dart';
import '../screens/productDetails.dart';

class CustomCardProduct extends StatefulWidget {
  final ProductModel product;
   CustomCardProduct({super.key, required this.product});

  @override
  State<CustomCardProduct> createState() => _CustomCardProductState();
}

class _CustomCardProductState extends State<CustomCardProduct> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
       Navigator.of(context).push(MaterialPageRoute(builder: (context)=>ProductDetails(productmodel: widget.product,)));
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 250,
            height: 200,

            decoration: BoxDecoration(

              boxShadow: [
                BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 10,
                    offset: Offset(10, 10)

                )

              ],),
            child: Card(
              color: Colors.white,
              elevation: 10,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(

                      widget.product.title.substring(0,10)
                      ,style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.normal,
                        color: Colors.grey
                    ),),
                    SizedBox(height: 2,),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("\$${widget.product.price}",style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.normal,
                            color: Colors.black
                        ),),
                      IconButton(onPressed: (){
                        setState(() {
                          Favorites.toggleFavorite(widget.product);
                          
                        });
                      }, icon: Favorites.isFavorite(widget.product) == false?Icon(Icons.favorite_border):Icon(Icons.favorite,color: Colors.red,))
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          Positioned(
              bottom: 90,
              right: 11,


              child: Image.network(widget.product.image,height: 110,width: 100,)),
          Positioned(
            bottom: 85,
            right: 11,
            child: Container(
              width: 70,
              height: 15,
              decoration: BoxDecoration(
                color: Colors.transparent,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 20,
                    spreadRadius: 4,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
              top: 10,
              left: 3,
              child: IconButton(onPressed: (){
                setState(() {
                  Carts.toggleCarts(widget.product);
                });
              }, icon:Carts.isInCart(widget.product) == false?Icon(Icons.shopping_cart_outlined): Icon(Icons.shopping_cart)))

        ],
      ),
    );
  }
}
