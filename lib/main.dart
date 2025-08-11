import 'package:flutter/material.dart';
import 'views/navigation/navigation_view.dart';
import 'providers/my_app_state.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        title: 'bibibubu',
        theme: ThemeData(
          textTheme: TextTheme(
            headlineMedium: TextStyle(fontSize: 30.0),
            titleLarge: TextStyle(fontSize: 25.0),
            bodyLarge: TextStyle(fontSize: 22.0),
          ),
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
          useMaterial3: true,
        ),
        home: NavigationView(title: 'Home Page'),
      ),
    );
  }
}
