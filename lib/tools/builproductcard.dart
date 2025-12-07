import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/bloc/cart.bloc.dart';
import 'package:mapharma/model/cart.mOdel.dart';
import 'package:mapharma/tools/address.dart';
import 'package:mapharma/tools/color.dart';

Widget buildProductCard(context, String imagePath,String nom_pharmacie,String nom_produit,int prix_produit, VoidCallback onTapCallback, int stock_id, int drug_id) {
  final Cart cart=Cart(quantite: 1,image: imagePath,drug_id: drug_id, stock_id: stock_id, nom_drug: nom_produit, pu: prix_produit, );
  return BlocBuilder<CartBloc, CartState>(
    builder:(context, state) {
      return GestureDetector(
      onTap: onTapCallback,
      child: Container(
        width: (MediaQuery.of(context).size.width / 2) - 20,
        height: 260,
        decoration: BoxDecoration(
          color: thirdColor,
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 125,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
              child: Image.network("$addressSansApi/storage/$imagePath", fit: BoxFit.contain),
            ),
            SizedBox(height: 5),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5),
              child: Text(nom_produit,
                  style: TextStyle(fontSize: 14, fontFamily: "GTWalsheimProLight")),
            ),
            SizedBox(height: 5),
            Row(
              children: [
                Container(
                  margin: EdgeInsets.only(left: 5),
                  height: 10,
                  width: 10,
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Text(nom_pharmacie,
                      style: TextStyle(color: Colors.grey, fontSize: 10)),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(left: 5, right: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("$prix_produit FCFA", style: TextStyle(fontSize: 18)),
                  FloatingActionButton(
                    heroTag: null,
                    onPressed: () {
                      context.read<CartBloc>().add(AddtoCart(cart: cart));
                      ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Ajouter au Panier'),
                                  backgroundColor: Colors.green,
                                  duration: Durations.short1 ,
                                ),
                              );
                    },
                    mini: true,
                    child: Icon(Icons.add),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    }
  );
}