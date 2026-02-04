import 'package:flutter/material.dart';
import 'package:fav_places/screens/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fav Places',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(255, 205, 189, 48),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 46, 30, 116),
          foregroundColor: Color.fromARGB(255, 252, 205, 205),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Color.fromARGB(255, 20, 9, 9),
          ),
          bodyMedium: TextStyle(
            fontSize: 16,
            color: Color.fromARGB(255, 33, 11, 11),
          ),
          bodySmall: TextStyle(
            fontSize: 14,
            color: Color.fromARGB(255, 54, 12, 12),
          ),
        
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 56, 37, 141),
            foregroundColor: const Color.fromARGB(255, 252, 205, 205),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}