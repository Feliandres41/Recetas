

import 'dart:async';

import 'package:flutter/material.dart';

class SplashWidget extends StatefulWidget{
  const SplashWidget({super.key});

  @override
  State<SplashWidget> createState() => _SplashWidgetState();
}

class _SplashWidgetState extends State<SplashWidget> {
  int tempo = 3;
  void initState(){
    super.initState();
    Timer.periodic(Duration(seconds: 1), (timer) {
      if(tempo==0){
        timer.cancel();
        Navigator.pushReplacementNamed(context, '/home');
      }else{
        setState(() {
          tempo--;
        });
      }
    },);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('$tempo'),
      ),
    );
  }
}