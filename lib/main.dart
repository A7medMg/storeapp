import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import 'package:storeapp/view/screens/home.dart';
import 'package:storeapp/view/screens/splashsCreen.dart';


void main() {
  //AddProduct().addporduct(title: 'dwadwa', price: 5.5, description: 'dwaaaaadwad', category: 'electronic', image: 'https://i.pravatar.cc' );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreen(),

      debugShowCheckedModeBanner: false,
     /* routes: {
        HomeScreen.id:(context)=>HomeScreen(),

      },
      initialRoute: HomeScreen.id,*/


    );
  }
}

