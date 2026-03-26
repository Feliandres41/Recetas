import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/material.dart';

class ProvidersRecipes extends ChangeNotifier{
  ProvidersRecipes(){
    print('Proveedores');
    getTags(tags);
    getRecipes();
  }
  final tags= '';
  Map recipesAll= {};
  Map tagsS = {};
  Future<void> getRecipes()async{
    final linkRecipes = 'https://dummyjson.com/recipes?limit=0';
    final parse = Uri.parse(linkRecipes);
    final respuesta = await http.get(parse);
    if (respuesta.statusCode==200){
      recipesAll = jsonDecode(respuesta.body);
      print('Api conectada exitosamente');
      notifyListeners();
    }else{
      print('Error en la conexión con la api');
    }
  }

  Future<void> getTags(String tag)async{
    final linkRecipes = 'https://dummyjson.com/recipes/tag/$tag';
    final parse = Uri.parse(linkRecipes);
    final respuesta = await http.get(parse);
    if (respuesta.statusCode==200){
      tagsS = jsonDecode(respuesta.body);
      print('Api conectada exitosamente con tags TAGS');
      notifyListeners();
    }else{
      print('Error en la conexión con la api');
    }
  }
}