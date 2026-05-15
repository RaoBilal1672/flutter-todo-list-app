import 'package:flutter/material.dart';
import 'todo.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,
      title: 'Todo List',

      theme: ThemeData(

        scaffoldBackgroundColor: const Color(0xFFEAEAEA),
        primaryColor: const Color(0xFFCB4154),

        appBarTheme: const AppBarTheme(

          backgroundColor: Color(0xFF011936),
          centerTitle: true,
          elevation: 0,

          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(

          filled: true,
          fillColor: Colors.white,

          hintStyle: const TextStyle(
            color: Colors.grey,
          ),

          border: OutlineInputBorder(

            borderRadius: BorderRadius.circular(12),

            borderSide: BorderSide.none,
          ),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(

          style: ElevatedButton.styleFrom(

            backgroundColor: const Color(0xFFCB4154),
            foregroundColor: Colors.white,

            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 14,
            ),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        cardTheme: const CardThemeData(

          color: Colors.white,
          elevation: 2,

          margin: EdgeInsets.symmetric(
            vertical: 6,
          ),
        ),
      ),

      home: const TodoScreen(),
    );
  }
}