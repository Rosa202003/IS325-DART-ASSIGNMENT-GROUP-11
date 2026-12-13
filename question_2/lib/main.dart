// lib/main.dart
import 'package:material_ui/material_ui.dart';
import 'even_odd_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Even/Odd App',
      debugShowCheckedModeBanner: false, // Removes the debug banner in the corner
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const EvenOddScreen(), // The starting screen
    );
  }
}