import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Disponibility extends StatefulWidget {
  const Disponibility({super.key});

  @override
  State<Disponibility> createState() => _DisponibilityState();
}

class _DisponibilityState extends State<Disponibility> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection("terrains").snapshots(),
      builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.black),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(
            child: Text(
              "Aucun terrain disponible",
              style: TextStyle(color: Colors.black),
            ),
          );
        }

        List<dynamic> terrains = [];
        for (var element in snapshot.data!.docs) {
          terrains.add(element);
        }

        return ListView.builder(
          itemCount: terrains.length,
          itemBuilder: (context, index) {
            final terrain = terrains[index];
            final nom = terrain['nom'];
            final emplacement = terrain['emplacement'];
            final prix = terrain['prix'];
            final type = terrain['type'];

            return Card(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: Colors.black, width: 1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListTile(
                title: Text(
                  "$type - $nom",
                  style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  "$emplacement - $prix",
                  style: const TextStyle(color: Colors.black54),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
