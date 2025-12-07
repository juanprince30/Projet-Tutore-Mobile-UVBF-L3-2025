import 'package:flutter/material.dart';
import 'package:mapharma/tools/color.dart';

Widget buildreservationCard(String date,String nom_medicament, int quantite, bool valider, bool encours, bool annuler,) {
  return Card(
    child: ListTile(
      leading: Icon(Icons.medical_services, color: primaryColor),
      title: Text(nom_medicament),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[ 
          Text("Quantité: ${quantite}"),
          Text("Date: ${date}"),
        ]
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        valider ? Icon(Icons.check_circle, color: Colors.green) : SizedBox(),
        encours ? Icon(Icons.check_circle, color: Colors.grey) : SizedBox(),
        annuler ? Icon(Icons.cancel, color: Colors.red) : SizedBox()
      ],),
    ),
  );
}