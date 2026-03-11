import 'package:flutter/material.dart';

class Regions extends StatefulWidget {
  const Regions({super.key});

  @override
  State<Regions> createState() => _RegionsState();
}

class _RegionsState extends State<Regions> {
  List<String> regions = ['Savane', 'Kara', 'Centrale', 'Plateaux', 'Maritime'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Régions')),
      body: ListView.builder(
        itemCount: regions.length,
        itemBuilder: (context, index) {
      // ListView(
      //   children: regions.map((region) {
          return GestureDetector(
            onTap: () {
              showDialog(context: context, builder: (context) {
                return AlertDialog(
                  title: Text('Disponibilité'),
                  content: Text('Aucune information disponible.'),
                  
                );
              });
            },
            child: Container(
            height: 90,
            width: MediaQuery.of(context).size.width,
            padding: EdgeInsets.all(24),
            alignment: Alignment.center,
            margin: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(.2),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.green, strokeAlign: 3)
            ),
              child: Text(regions[index])),
          );
        }
      
      ),
    );
  }
}