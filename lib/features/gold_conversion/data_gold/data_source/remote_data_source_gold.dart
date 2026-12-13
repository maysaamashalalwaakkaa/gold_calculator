

import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/gold_model.dart';

class RemoteDataSourceGold {

  Future<GoldModel> getGold() async{
    final response=await http.get(Uri.parse('https://lirascope.syria-cloud.sy/api/v1/gold/latest?lang=en'));
    if(response.statusCode==200 || response.statusCode==201){
      print('Success Process');
      Map<String,dynamic> data=jsonDecode(response.body);
      return GoldModel.fromJson(data);
    }
    else{
      throw Exception('Erorr Process');
    }
    
    
  }

}