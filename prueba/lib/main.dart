

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:prueba/providers_recipes.dart';
import 'package:prueba/widgets/home_widget.dart';
import 'package:prueba/widgets/splash_widget.dart';

void main(){
  runApp(providerRecipe());
}

class providerRecipe extends StatelessWidget{
  const providerRecipe({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (_)=>ProvidersRecipes())
    ],
    child: Myapp(),);
  }
}

class Myapp extends StatelessWidget{
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/':(context)=>SplashWidget(),
        '/home':(context)=>HomeWidget()
      },
      theme: ThemeData.dark().copyWith(
        appBarTheme: AppBarThemeData(
          backgroundColor: const Color.fromARGB(255, 226, 27, 13)
        )
      ),
    );
  }
}