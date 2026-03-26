

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:prueba/providers_recipes.dart';

class TagsWidget extends StatelessWidget{
   const TagsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Consumer<ProvidersRecipes>(builder: 
      (context, value, child) {
        // final B = Provider.of<ProvidersRecipes>(context).getTags(tag);
        // final tag = value.tagsS;
        final dato = value.tagsS;
        // final recetas = dato['recipes'] ?? [];
        final tag = dato['recipes'];
        return
        // Text('$tag') ;
        ListView.builder(
          itemBuilder: (context, index) => 
          ListTile(
            title: Text('${tag[index]['name']}'),
          ),
          itemCount: tag.length,
        );
      },),
    );
  }
}