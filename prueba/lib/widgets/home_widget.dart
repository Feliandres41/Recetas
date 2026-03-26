


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:prueba/providers_recipes.dart';
import 'package:prueba/widgets/details_widget.dart';

class HomeWidget extends StatelessWidget{
  const HomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // final dato = Provider.of<providerRecipe>(context);
    List tags = [];
    return Scaffold(
      appBar: AppBar(
        // automaticallyImplyLeading: false,
        // automaticallyImplyActions: false,
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Recipes app'),
            Icon(Icons.food_bank)
          ],
        ),
      ),
      // drawer: Drawer(
      //   child: Consumer<ProvidersRecipes>(builder: 
      //   (context, value, child) {
      //     final tags = value.tags;
      //     return ListView.builder(
      //       itemBuilder: (context, index) => 
      //       // Text(tags[index]),
      //       GestureDetector(
      //         // onTap: ,
      //         child: Container(
      //           height: 40,
      //           child: Card(
      //             child: Text(tags[index],textAlign: TextAlign.center,),
      //           ),
      //         ),
      //       ),
      //       itemCount: tags.length,
      //     );
      //   },),
      // ),
//       drawer: Drawer(
//   child: Consumer<ProvidersRecipes>(
//     builder: (context, value, child) {
//       // final tags = value.t;

//       if (tags.isEmpty) {
//         return Center(child: Text('No hay tags'));
//       }

//       return ListView.builder(
//         itemCount: tags.values.length,
//         itemBuilder: (context, index) {
//           final tag = tags.values.elementAt(index);
//           return ListTile(
//             title: Text(tag.toString()),
//           );
//         },
//       );
//     },
//   ),
// ),
      


      body: 
          Consumer<ProvidersRecipes>(builder: (context, value, child) {
            
            final dato = value.recipesAll;
            final recetas = dato['recipes'] ?? [];
            // tags = Provider.of<ProvidersRecipes>(context).tags;
            return ListView.builder(
              itemBuilder: (context, index) => 
              Container(
                width: double.infinity,
                child: Card(

                  shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(0)),//carta
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(recetas[index]['name'],
                        style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22),
                        ),
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),//imagen
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsWidget(comida: recetas[index]),));
                          },
                          child: FadeInImage(
                            placeholder: AssetImage('assets/loading.gif'), 
                            image: NetworkImage(recetas[index]['image']),
                            width: double.infinity,
                            height: 300,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      // Text('Dificultad: ${recetas[index]["difficulty"]}'),
                      Padding(
                        padding: const EdgeInsets.only(top: 10),//1 barra
                        child: Row(
                          spacing: 50,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Text('Dificultad: ',style: TextStyle(fontWeight: FontWeight.bold),),
                                Text("${recetas[index]['difficulty']}"),
                                recetas[index]['difficulty']=='Easy'
                                ? Icon(Icons.signal_cellular_alt,color: Colors.green,)
                                : Icon(Icons.signal_cellular_alt_2_bar_rounded,color: Colors.amber,)
                              ],
                            ),
                            Row(
                              children: [
                                Text('Tiempo de preparación: ',style: TextStyle(fontWeight: FontWeight.bold),),
                                Text('${recetas[index]['prepTimeMinutes']} min',
                                overflow: TextOverflow.ellipsis,
                                maxLines: 3,),
                                // Icon(Icons.timer,color: ,)
                                // recetas[index]['difficulty']=='Easy'
                                // ? Icon(Icons.timer,color: Colors.green,)
                                // : Icon(Icons.timer,color: Colors.amber,)
                              ],
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Row(
                          children: [
                            Text('Tipo de cocina: ',style: TextStyle(fontWeight: FontWeight.bold),),
                            Text('${recetas[index]['cuisine']}')
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Row(
                          children: [
                            Text('Calificación: ',style: TextStyle(fontWeight: FontWeight.bold)),
                            recetas[index]['rating']==5
                            ? Row(
                              children: [
                                Icon(Icons.star,color: Colors.amber,),
                                Icon(Icons.star,color: Colors.amber,),
                                Icon(Icons.star,color: Colors.amber,),
                                Icon(Icons.star,color: Colors.amber,),
                                Icon(Icons.star,color: Colors.amber,)
                              ],
                            ):recetas[index]['rating']>=4.5
                            ?Row(
                              children: [
                                Icon(Icons.star,color: Colors.amber,),
                                Icon(Icons.star,color: Colors.amber,),
                                Icon(Icons.star,color: Colors.amber,),
                                Icon(Icons.star,color: Colors.amber,),
                                Icon(Icons.star_half,color: Colors.amber,),
                              ],
                            )
                            : recetas[index]['rating']>=4
                            ? Row(
                              children: [
                                Icon(Icons.star,color: Colors.amber,),
                                Icon(Icons.star,color: Colors.amber,),
                                Icon(Icons.star,color: Colors.amber,),
                                Icon(Icons.star,color: Colors.amber,),
                              ],
                            )
                            : Row(
                              children: [
                                Icon(Icons.star,color: Colors.amber,),
                                Icon(Icons.star,color: Colors.amber,),
                                Icon(Icons.star,color: Colors.amber,),
                              ],
                            )
                        
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Row(
                          children: [
                            Text('Tag principal: ',style: TextStyle(fontWeight: FontWeight.bold)),
                            // ...recetas[index]['tags'].value.map()
                            Row(
                              children: [
                                Text(((recetas[index]['tags']) as List).join(', '))
                              ],
                            )

                          ],
                        ),
                      ),

                      SizedBox(
                        height: 20,
                      )
                    ],
                  ),
                ),
              ),
              itemCount: recetas.length,
            );
          },
        ),
        
        
    );
  }
}