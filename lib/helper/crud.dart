import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class Crud {
  Dio dio = Dio();
  Future <dynamic>get(String url)async{
  Response response=await dio.get(url);
  if(response.statusCode==200){
    return response.data;
  }else{
    throw Exception('Failed to load data,status code: ${response.statusCode}');

  }

  }
  Future <dynamic>post({required String url,@required dynamic data,@required String? token})async {
    Map<String,dynamic>?headers={};
    if (token != null) {
      headers.addAll({
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      });
    }

    Response response = await dio.post(url, data:  data);
    if (response.statusCode == 200) {
      return response.data;
    }else{
      throw Exception('Failed to load data,status code: ${response.statusCode},body: ${response.data}');

    }




  }
  Future <dynamic>put({required String url,@required dynamic data,@required String? token})async {
    Map<String,dynamic>?headers={};
    if (token != null) {
      headers.addAll({
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      });
    }

    Response response = await dio.post(url, data:  data);
    if (response.statusCode == 200) {
      return response.data;
    }else{
      throw Exception('Failed to load data,status code: ${response.statusCode},body: ${response.data}');

    }




  }

}