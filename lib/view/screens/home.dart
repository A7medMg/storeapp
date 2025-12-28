import 'package:flutter/material.dart';
import 'package:storeapp/models/productModel.dart';
import 'package:storeapp/view/screens/prodactBycat.dart';

import '../../services/getAllcategories.dart';
import '../../services/getallproduct.dart';
import '../widgets/customcardproduct.dart';
import 'favoriets.dart';

class HomeScreen extends StatefulWidget {
  static String id = "home";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        title: Text(
          'New trend',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: IconButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context)=>FavoritesScreen()));
              },
              icon: Image.asset("assets/cart.png"),
            ),
          ),
        ],
      ),
      body: ListView(
        children: [
          SizedBox(
            height: 50,
            child: FutureBuilder<List<dynamic>>(
              future: AllCategoriesServices().getAllCategories(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, i) => GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => ProductByCat(
                                  catName: snapshot.data![i],
                                )));
                      },
                      child: Card(
                        color: Colors.white,
                        elevation: 10,
                        shadowColor: Colors.grey.withOpacity(0.1),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Center(child: Text(snapshot.data![i].toString())),
                        ),
                      ),
                    ),
                  );
                } else {
                  return Center(child: Text(""));
                }
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(top: 20.0, left: 10, right: 10),
            child: FutureBuilder<List<ProductModel>>(
              future: AllProductServices().getAllProduct(),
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


        ],
      ),
    );
  }
}
