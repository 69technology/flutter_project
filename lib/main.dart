// main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'userProvider.dart';
import 'auth_screen.dart';
import 'theme_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Banking UI',
          theme: themeProvider.isDarkMode
              ? ThemeData.dark().copyWith(
                  primaryColor: Colors.deepPurple,
                  scaffoldBackgroundColor: Colors.grey[900],
                )
              : ThemeData(
                  primarySwatch: Colors.deepPurple,
                  scaffoldBackgroundColor: const Color(0xFF2C2C8A),
                ),
          home: const AuthScreen(),
        );
      },
    );
  }
}