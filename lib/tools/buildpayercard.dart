import 'package:flutter/material.dart';
import 'package:mapharma/tools/address.dart';
import 'package:mapharma/tools/color.dart';

Widget buildpayerCard(context,String image,String nom_medicament, VoidCallback onTapCallback1, VoidCallback onTapCallback2, int quantite, int pu, int drug_id, VoidCallback bloccall){
  
  return Column(
    children: [
      Container(
        width: (MediaQuery.of(context).size.width) - 40,
        height: 160,
        decoration: BoxDecoration(
          color: thirdColor,
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        child: Row(
          children: [
            Container(
              width: 100,
              height: 125,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
              child: Image.network("$addressSansApi/storage/$image", fit: BoxFit.contain),
            ),
            Container(
              width: (MediaQuery.of(context).size.width) - 40-100,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top:15, left:15, right:15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("$nom_medicament", style: const TextStyle(fontSize: 17, fontFamily: "Gendy"),),
                        GestureDetector(
                          onTap: bloccall,
                          child:Icon(Icons.close, color: Colors.grey,),
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top:5,left:15, right:15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Quantite", style: const TextStyle(fontSize: 14, fontFamily: "Gendy"),),
                        Padding(
                          padding: const EdgeInsets.only(right: 5.0),
                          child: Text("$quantite"),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 5,left:15, right:15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Prix unitaire", style: const TextStyle(fontSize: 14, fontFamily: "Gendy"),),
                        Padding(
                          padding: const EdgeInsets.only(right: 5.0),
                          child: Text("$pu"),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left:15, right:15),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            height: 40,
                            width: 50,
                            child: TextButton(onPressed: onTapCallback2,
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: thirdColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8), // Bord arrondi
                                    side: BorderSide(width: 1, color: primaryColor)
                                  ),
                               ),
                              child: Text("-", style: const TextStyle(fontSize: 20, fontFamily: "Gendy"),),
                            ),
                          ),
                          SizedBox(width: 8,),
                          Text("$quantite", style: const TextStyle(fontSize: 20, fontFamily: "Gendy"),),
                          SizedBox(width: 8,),
                          Container(
                            height: 40,
                            width: 50,
                            child: TextButton(onPressed: onTapCallback1,
                               style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                               ),
                              child: Text("+", style: const TextStyle(fontSize: 20, fontFamily: "Gendy"),),
                            ),
                          ),
                        ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left:15),
                    child: Text("${pu*quantite} Fcfa ", style: const TextStyle(fontSize: 20, fontFamily: "Gendy"),),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      SizedBox(height: 20,),
    ],
  );
}