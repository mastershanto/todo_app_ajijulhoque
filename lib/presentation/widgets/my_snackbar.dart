import 'package:flutter/material.dart';

mySnackBar(massage, context) {
    return ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(massage,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.greenAccent,),textAlign: TextAlign.center,),),);}