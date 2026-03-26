

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:prueba/providers_recipes.dart';
import 'package:prueba/widgets/tags_widget.dart';

class DetailsWidget extends StatelessWidget{
  Map comida = {};
  DetailsWidget({super.key, required this.comida});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(comida['name']),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Image(image: NetworkImage(comida['image']),
              height: 300,
              width: double.infinity,
              fit: BoxFit.fitWidth,
              ),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(9.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 50,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.timer),
                            Text('${comida['prepTimeMinutes']} min')
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.star),
                            Text('${comida['rating']}')
                          ],
                        ),
                        Row(
                          children: [
                            comida['difficulty']=='Easy'
                            ? Icon(Icons.signal_cellular_alt,color: Colors.green,)
                            : Icon(Icons.signal_cellular_alt,color: Colors.yellow,),
                            Text('${comida['difficulty']}')
                          ],
                        ),
                      ],
                    ),
                  ),
                  Card(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 80,
                      children: [
                        Text('Ingredientes',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22),),
                        Column(
                          // mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ...comida['ingredients'].map((a)=>Text('$a'))
                          ],
                        )
                      ],
                    ),
                  ),
        ///
                  Card(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 50,
                      children: [
                        Row(
                          // crossAxisAlignment: CrossAxisAlignment.center,
                          // mainAxisAlignment: Main,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Text('Instrucciones',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22),),
                            ),
                          ],
                        ),
                        Expanded(
                          child: Column(
                            // mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ...comida['instructions'].map((a)=>Text('- $a',overflow: TextOverflow.ellipsis,maxLines: 3,))
                            ],
                          ),
                        )
                      ],
                    ),
                  ),

                  Column(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    Row(
                      // crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Tags',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22),)
                      ],
                    ),
                   Row(
                    //  children: [
                    //   Flexible(
                    //     child: ListView.builder(
                    //       shrinkWrap: true,
                    //       physics: NeverScrollableScrollPhysics(),
                    //       itemBuilder: (context, index) {
                    //         return Text(" 3456967348yu");
                    //       },
                    //       itemCount: comida['tags'].length,
                    //     ),
                    //   )
                    // ],
                    children: [
                      
                      Flexible(
                        child: Wrap(
                          children: 
                            comida['tags'].map<Widget>(
                              (tag) => ElevatedButton(
                                style: ButtonStyle(
                                  animationDuration: Duration(seconds: 2),
                                ),
                                onPressed: () async{
                                  await Provider.of<ProvidersRecipes>(context,listen: false).getTags(tag);
                                  Navigator.push(context, 
                                  MaterialPageRoute(builder: (context) => TagsWidget(),));
                                },child: Text('$tag',style: TextStyle(color: Colors.white),),
                              )
                              
                            )
                          .toList()
                        
                        ),
                      )
                    ],
                  ),
                      
                ],
              )





                  // Container(
                  //   width: double.infinity,
                  //   // height: 50,
                  //   child: Card(
                  //     child: Row(
                  //       children: [
                  //         Row(
                  //           mainAxisAlignment: MainAxisAlignment.center,
                  //           children: [
                  //             Text('Tags',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22),)
                  //           ],
                  //         ),
                  //         Row(
                  //           children: [
                  //             ...comida['tags'].map((tag)=>Text( tag))
                  //           ],
                  //         )
                  //       ],
                  //     ),
                  //   ),
                  // )
                ],
              ),
              Padding(padding: EdgeInsets.only(bottom: 20))
            ],
          ),
        ),
      ),
    );
  }
}