import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/images/SportLocate.jpeg"),
          const Text(
            "Sport Locate",
            style: TextStyle(fontSize: 42, fontFamily: 'Beige', color: Colors.black),
          ),
          const Text(
            "Bienvenue sur l'appli qui vous aidera a trouve un terrain ou jouer a Lome",
            style: TextStyle(fontSize: 24, color: Colors.black),
            textAlign: TextAlign.center,
          ),
          const Padding(padding: EdgeInsets.all(30)),
        ],
      ),
    );
  }
}
