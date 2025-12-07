import 'package:flutter/material.dart';
import 'package:mapharma/tools/color.dart';

Widget buildPharmacyCard(context, String nomPharma, String ville, String addresse,VoidCallback onTapCallback, String distance) {
  return GestureDetector(
    onTap: onTapCallback,
    child: Container(
      width: (MediaQuery.of(context).size.width) - 40,
      height: 160,
      decoration: BoxDecoration(
        color: thirdColor,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(nomPharma, style: const TextStyle(fontSize: 17, fontFamily: "Gendy"),),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(width: 1, color: Colors.grey),
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                  child: Text("$distance", style: const TextStyle(fontSize: 11, fontFamily: "Gendy"),),
            
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 15, left: 15),
            child: Row(
              children: [
                Icon(Icons.location_on, size: 14, color: primaryColor,),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text("$ville, $addresse", style: const TextStyle(fontSize: 14, fontFamily: "Gendy", color: Colors.grey),),
                ), 
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top:5,right: 15, left: 15),
            child: Row(
              children: [
                Icon(Icons.access_time, size: 14, color: primaryColor,),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text("Garde 8:00 - 21:00", style: const TextStyle(fontSize: 14, fontFamily: "Gendy", color: Colors.grey),),
                ), 
              ],
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.only(top:5,right: 15, left: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Container(
    
                    height: 1,
                    width: MediaQuery.of(context).size.width-80,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Ouvert actuellement", style: const TextStyle(fontSize: 14, fontFamily: "Gendy", color: primaryColor),),
                Row(
                  children: [
                    Text("Voir les produits ", style: const TextStyle(fontSize: 11,color: primaryColor, fontFamily: "Gendy"),),
                    Icon(Icons.arrow_drop_down, size: 11,color: primaryColor)
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}