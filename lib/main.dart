import 'package:flutter/material.dart';
import 'package:sportlocate/pages/Disponibility.dart';
import 'package:sportlocate/pages/add_terrain.dart';
import 'package:sportlocate/pages/home_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentIndex = 0;

  final List<Widget> pages = [HomePage(), Disponibility(), AddTerrain()];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme.light(
          primary: Colors.black,
          secondary: Colors.black,
        ),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
      ),
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 60),
              child: pages[_currentIndex],
            ),
            if (_currentIndex > 0)
              Positioned(
                top: 20,
                left: 10,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black, size: 28),
                  onPressed: () {
                    setState(() {
                      _currentIndex--;
                    });
                  },
                ),
              ),
          ],
        ),
        floatingActionButton: _currentIndex == 0
            ? FloatingActionButton.extended(
                onPressed: () => setState(() => _currentIndex = 1),
                backgroundColor: Colors.black,
                label: const Text('Discover', style: TextStyle(color: Colors.white)),
                icon: const Icon(Icons.arrow_forward, color: Colors.white),
              )
            : _currentIndex == 1
                ? FloatingActionButton.extended(
                    onPressed: () => setState(() => _currentIndex = 2),
                    backgroundColor: Colors.black,
                    label: const Text('Ajouter', style: TextStyle(color: Colors.white)),
                    icon: const Icon(Icons.add, color: Colors.white),
                  )
                : null,
      ),
    );
  }
}
