import 'package:flutter/material.dart';
import '../screens/cartView.dart';
import '../screens/favoriets.dart';
import '../screens/home.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int currentIndex = 0;

  final List<Widget> screens = [
    HomeScreen(),
    FavoritesScreen(),
    CartView()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: screens[currentIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 10.0, left: 10, right: 10),
        child: Container(
          decoration: BoxDecoration(
            // color: Colors.white,
              boxShadow: [
                BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 10,
                    offset: Offset(10, 10)

                )

              ]
          ),
          child: Card(
            color: Colors.white,
            elevation: 10,
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(vertical: 10, horizontal: 3),
              child: Row(

                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(
                    icon: Icon(Icons.home),
                    onPressed: () {
                      setState(() {
                        currentIndex = 0;
                      });
                    },

                  ),
                  IconButton(
                    icon: Icon(Icons.favorite),
                    onPressed: () {
                      setState(() {
                        currentIndex = 1;
                      });
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.shopping_cart),
                    onPressed: () {
                      setState(() {
                        currentIndex = 2;
                      });
                    },

                  )


                ],
              ),
            ),
          ),
        ),
      )
    );
  }
}
