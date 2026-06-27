import 'package:flutter/material.dart';
import 'screens/task_screen.dart';


void main(){

  runApp(
    const MyApp(),
  );

}



class MyApp extends StatelessWidget{


  const MyApp({super.key});


  @override
  Widget build(BuildContext context){


    return MaterialApp(

      debugShowCheckedModeBanner:false,


theme: ThemeData(

  primarySwatch: Colors.green,


  scaffoldBackgroundColor:
      const Color(0xffeef5ff),


  appBarTheme: const AppBarTheme(

    backgroundColor: Colors.green,

    centerTitle: true,

    elevation: 2,


    titleTextStyle: TextStyle(

      color: Colors.white,

      fontSize: 22,

      fontWeight: FontWeight.bold,

    ),

  ),

),


      home: const TaskScreen(),

    );


  }

}