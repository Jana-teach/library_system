import 'package:flutter/material.dart';
import 'package:library_system/providers/auth_provider.dart';
import 'package:library_system/providers/book_provider.dart';
import 'package:library_system/screens/loginpage.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
     ChangeNotifierProvider<auth_provider>(create: (create)=> auth_provider()),
     ChangeNotifierProvider<book_provider>(create: (create)=> book_provider())
    ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: loginpage(),
      ),
    );
  }
}
