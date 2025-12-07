import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/bloc/cart.bloc.dart';
import 'package:mapharma/model/cart.mOdel.dart';
import 'package:mapharma/model/drug.model.dart';
import 'package:mapharma/model/stock.model.dart';
import 'package:mapharma/tools/address.dart';
import 'package:mapharma/tools/color.dart';

class Detailspage extends StatefulWidget {
  final Drug drug;
  final Stock stock;
  final String nompharma;
  const Detailspage({required this.stock,required this.nompharma,required this.drug, super.key});

  @override
  State<Detailspage> createState() => _DetailspageState();
}

class _DetailspageState extends State<Detailspage> {
  bool _descriptionIsExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fifthColor,
      appBar: AppBar(
        title: Text("Details du Produit"),
        centerTitle: true,
        actions: [
          Icon(Icons.favorite_border),
          SizedBox(width: 5,),
          Icon(Icons.share),
          SizedBox(width: 5,),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height/3,
              color: thirdColor,
              child: Image.network("$addressSansApi/storage/${widget.drug.photo_drug}", fit: BoxFit.contain),
            ),
            SizedBox(
              height: 20,
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: 100,
              child: Padding(
                padding: const EdgeInsets.only(left:10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.drug.nom_drug, style: TextStyle(fontSize: 17, fontFamily: "Gendy")),
                    Text(widget.nompharma, style: TextStyle(color: Colors.grey,fontSize: 14, fontFamily: "GTWalsheimProLight")),
                    Text("${widget.stock.prixUnitaire}", style: TextStyle(fontSize: 17, fontFamily: "Gendy")),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BlocBuilder<CartBloc, CartState>(
                    builder:(context, state){
                      final Cart cart= Cart(quantite: 1,image: widget.drug.photo_drug,drug_id: widget.drug.id, stock_id: widget.stock.id, nom_drug: widget.drug.nom_drug, pu: widget.stock.prixUnitaire);
                      return ElevatedButton(
                        onPressed: (){
                          context.read<CartBloc>().add(AddtoCart(cart: cart) );
                          ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Ajouter au Panier'),
                                  backgroundColor: Colors.green,
                                  duration: Durations.short1 ,
                                ),
                              );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8), // Bord arrondi
                          ),
                        ),
                        child: Text("Reserver le Produit", style: TextStyle(color: thirdColor),),
                      );
                    } 
                  ),
                  ElevatedButton(
                    onPressed: (){},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: thirdColor,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(width: 1, color: primaryColor),
                        borderRadius: BorderRadius.circular(8), // Bord arrondi
                      ),
                    
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Voir Sur la map", style: TextStyle(color: primaryColor),),
                        SizedBox(
                          width: 5,
                        ),
                        Icon(Icons.location_on, color: primaryColor,),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            SizedBox(
              height: 400,
              width: MediaQuery.of(context).size.width-20,
              child: Column(
                children: [
                  Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: thirdColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 5, right: 5),
                      child: Row( 
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Instructions", style: TextStyle(fontFamily: "Gendy", fontSize: 14),),
                          Icon(Icons.arrow_right),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        _descriptionIsExpanded = !_descriptionIsExpanded;
                      });
                    },
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: thirdColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 5, right: 5),
                        child: Row( 
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Decription", style: TextStyle(fontFamily: "Gendy", fontSize: 14),),
                            AnimatedRotation(
                              duration: const Duration(milliseconds: 300),
                              turns: _descriptionIsExpanded ? 0.25 : 0, // 90° = 0.25 turn
                              child: const Icon(Icons.arrow_right),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: AnimatedCrossFade(
                      duration: const Duration(milliseconds: 300),
                      firstChild: const SizedBox.shrink(),
                      secondChild: Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Container(
                          width: MediaQuery.of(context).size.width - 20,
                          child: Text(
                            widget.drug.description,
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                      ),
                      crossFadeState: _descriptionIsExpanded
                          ? CrossFadeState.showSecond
                          : CrossFadeState.showFirst,
                    ),
                  ),

                  SizedBox(height: 10,),
                  Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: thirdColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 5, right: 5),
                      child: Row( 
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Caracteristiques", style: TextStyle(fontFamily: "Gendy", fontSize: 14),),
                          Icon(Icons.arrow_right),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: thirdColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 5, right: 5),
                      child: Row( 
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Contre-Indications", style: TextStyle(fontFamily: "Gendy", fontSize: 14),),
                          Icon(Icons.arrow_right),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                ],
              ),
            ),
            SizedBox(
              height: 5,
            ),
          ],
        ),
      ),
    );
  }
}