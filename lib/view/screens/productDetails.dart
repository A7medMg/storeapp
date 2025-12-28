import 'package:flutter/material.dart';

import '../../models/productModel.dart';

class ProductDetails extends StatefulWidget {
  static String id = "productDetails";
  final ProductModel productmodel;

   ProductDetails({super.key,required this.productmodel});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  bool isFav = false;

  int count=1;

  late dynamic price=widget.productmodel.price;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Product Details"),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding:  EdgeInsetsGeometry.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Card(
                    color: Colors.white,
                    elevation: 10,
                    child: Image.network(widget.productmodel.image,height: 400,width: double.infinity,),
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: IconButton(
                    onPressed: () {
                      setState(() {
                        isFav = !isFav;
                      });
                    },
                    icon: isFav == false
                        ? Icon(Icons.favorite_border_outlined, size: 30)
                        : Icon(Icons.favorite, size: 30, color: Colors.red),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
             // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.productmodel.title.substring(0, 16),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black45,
                  ),
                ),
                Spacer(),


                Text(
                  "\$${price}",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black45,
                  ),
                ),

              ],
            ),
            SizedBox(height: 10),
            Card(

              shadowColor: Colors.grey.withOpacity(0.1),
              elevation: 10,
              color: Colors.white,
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 3,
                  vertical: 30,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,

                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10.0, right: 20),
                      child: CircleAvatar(
                        backgroundColor: Colors.grey,
                        radius: 20,
                        child: IconButton(
                          onPressed: () {
                            setState(() {

                              count++;
                              price=widget.productmodel.price*count;
                            });
                          },
                          icon: Icon(Icons.add),
                        ),
                      ),
                    ),
                    Text(
                      count.toString(),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 10),

                      child: CircleAvatar(
                        backgroundColor: Colors.grey,
                        radius: 20,
                        child: IconButton(
                          onPressed: () {
                            setState(() {
                              count--;
                              price=widget.productmodel.price*count;
                              if(count<0&& price< 0){
                                price=0;
                                count=0;
                              }
                            });
                          },
                          icon: Icon(Icons.remove),
                        ),
                      ),
                    ),
                    ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: const WidgetStatePropertyAll(Colors.grey),

                        ),
                        onPressed: (){}, child: const Text("Add to cart"))
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Text("Details",style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),),
            SizedBox(height: 10),


            Container(

              width: double.infinity,

              //color: Colors.grey,
              child:Text(

                widget.productmodel.description,
                overflow: TextOverflow.ellipsis,
                maxLines: 4,
                style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
                color: Colors.black54,
              ),),

            ),
            SizedBox(height: 20),
            Row(

              children: [
                Text("Rating",style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                )),
                Spacer(),
                ...List.generate(widget.productmodel.rating.rate.round(), (index) => Icon(Icons.star,color: Colors.yellow,))

              ],
            )

          ],
        ),
      ),
    );
  }
}
