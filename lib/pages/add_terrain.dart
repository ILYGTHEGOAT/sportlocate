import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddTerrain extends StatefulWidget {
  const AddTerrain({super.key});

  @override
  State<AddTerrain> createState() => _AddTerrainState();
}

class _AddTerrainState extends State<AddTerrain> {
  final _formKey = GlobalKey<FormState>();

  final terrainNameController = TextEditingController();
  final emplacementNameController = TextEditingController();
  final prixNameController = TextEditingController();
  String selectedType = "Foot";

  @override
  void dispose() {
    terrainNameController.dispose();
    emplacementNameController.dispose();
    prixNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(30),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: TextFormField(
                style: const TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  labelText: 'Nom Terrain',
                  labelStyle: TextStyle(color: Colors.black),
                  hintText: 'Entre le nom du terrain',
                  hintStyle: TextStyle(color: Colors.black38),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black, width: 2),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Tu dois completer ce texte";
                  }
                  return null;
                },
                controller: terrainNameController,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: TextFormField(
                style: const TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  labelText: 'Emplacement',
                  labelStyle: TextStyle(color: Colors.black),
                  hintText: "Entre l'emplacement du terrain",
                  hintStyle: TextStyle(color: Colors.black38),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black, width: 2),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Tu dois completer ce texte";
                  }
                  return null;
                },
                controller: emplacementNameController,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: TextFormField(
                style: const TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  labelText: 'Prix du terrain',
                  labelStyle: TextStyle(color: Colors.black),
                  hintText: "Entre le prix et precise le montant si c'est payant",
                  hintStyle: TextStyle(color: Colors.black38),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black, width: 2),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Tu dois completer ce texte";
                  }
                  return null;
                },
                controller: prixNameController,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Type de terrain",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                  Row(
                    children: [
                      Radio<String>(
                        value: "Foot",
                        groupValue: selectedType,
                        activeColor: Colors.black,
                        onChanged: (value) => setState(() => selectedType = value!),
                      ),
                      const Text("Foot ⚽", style: TextStyle(color: Colors.black)),
                      Radio<String>(
                        value: "Basket",
                        groupValue: selectedType,
                        activeColor: Colors.black,
                        onChanged: (value) => setState(() => selectedType = value!),
                      ),
                      const Text("Basket 🏀", style: TextStyle(color: Colors.black)),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final terrainName = terrainNameController.text;
                    final emplacementName = emplacementNameController.text;
                    final prixName = prixNameController.text;

                    FirebaseFirestore.instance.collection("terrains").add({
                      'type': selectedType,
                      'nom': terrainName,
                      'emplacement': emplacementName,
                      'prix': prixName,
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("TERRAIN ENREGISTRE"),
                        backgroundColor: Colors.black,
                      ),
                    );

                    terrainNameController.clear();
                    emplacementNameController.clear();
                    prixNameController.clear();
                  }
                },
                child: const Text("Envoyer"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
