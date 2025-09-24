import 'package:flutter/material.dart';
import 'package:notepad_app/page_route/page_route.dart';
import 'package:notepad_app/pages/home_page/home_page.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData( colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      routes: AllPageRoute.mRoutes,
      // home: HomePage(),
      
    );
  }
}
