import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:flutter_furniture_app/models/products_list.dart';

class ApiServices {


  Future<List<ProductListModel>?> getProducts () async{
    
    try {
      var response = await http.get(Uri.parse('https://5f210aa9daa42f001666535e.mockapi.io/api/products'));

      if(response.statusCode == 200){

        List<ProductListModel> productListModel = List<ProductListModel>.from(json.decode(response.body).map((element) => ProductListModel.fromJson(element)));

        return productListModel;
      }
      
    }catch (e){
      print('API ERROR ==> ${e.toString()}');
    }
    
    return null;
  }
}