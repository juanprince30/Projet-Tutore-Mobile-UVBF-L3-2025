import 'package:flutter/material.dart';
import 'package:mapharma/model/drug.model.dart';
import 'package:mapharma/model/drugstore.model.dart';
import 'package:mapharma/model/stock.model.dart';
import 'package:mapharma/pages/homepages/detailsdrugpage.dart';
import 'package:mapharma/pages/homepages/searchpage.dart';
import 'package:mapharma/tools/builproductcard.dart';
import 'package:mapharma/tools/color.dart';
import 'package:mapharma/tools/realIndex.dart';

class Allproductpage extends StatefulWidget {
  final List<Drug> drug;
  final List<Drugstore> drugstore;
  final List<Stock> stock;
  const Allproductpage({required this.drug,required this.drugstore, required this.stock,super.key});

  @override
  State<Allproductpage> createState() => _AllproductpageState();
}

class _AllproductpageState extends State<Allproductpage> {
  TextEditingController searchController = TextEditingController();
  
  List<int> produit=[1,2,3,4,5,6,7];//a remplacer et supprimer pour former les cards

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(title: Text("Tous les Produits"),),
      backgroundColor: fifthColor,
      body: SingleChildScrollView(
        child: Column(
            children: [
              
              Container(
                margin: EdgeInsets.only(left: 8, right: 8),
                width: MediaQuery.of(context).size.width,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 20),
                      width: MediaQuery.of(context).size.width-(MediaQuery.of(context).size.width/4)-20,
                      height: 50,
                      child: TextFormField(
                        controller: searchController,
                        keyboardType: TextInputType.text,
                        readOnly: true, // pour empêcher d’écrire ici
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Searchpage(
                                drugs: widget.drug,
                                drugstore: widget.drugstore,
                                stocks: widget.stock,
                              )),
                            );
                          },
                        style: const TextStyle(
                          color: fourthColor,
                        ),
                        decoration:  InputDecoration(
                          filled: true,
                          fillColor: thirdColor,
                          border: OutlineInputBorder(borderSide: BorderSide.none,borderRadius: BorderRadius.all(Radius.circular(20))),
                          labelText: 'Rechercher',
                          labelStyle: TextStyle(color: primaryColor),
                          prefixIcon: Icon(Icons.search, color: primaryColor), // icône de recherche
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            borderSide: BorderSide(color: primaryColor), // bordure noire
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            borderSide: BorderSide(color: primaryColor, width: 2), // bordure noire plus épaisse quand actif
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: (){
                        Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Searchpage(
                                drugs: widget.drug,
                                drugstore: widget.drugstore,
                                stocks: widget.stock,
                              )),
                            );
                      },
                      child: Container(
                        margin: EdgeInsets.only(bottom: 20),
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: primaryColor,
                            width: 2,
                          ),
                          color: thirdColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.filter_list ,color: primaryColor,),
                      ),
                    ),
                    GestureDetector(
                      onTap: (){
                        Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Searchpage(
                                drugs: widget.drug,
                                drugstore: widget.drugstore,
                                stocks: widget.stock,
                              )),
                            );
                      },
                      child: Container(
                        margin: EdgeInsets.only(bottom: 20),
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: primaryColor,
                            width: 2,
                          ),
                          color: thirdColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.photo_camera, color: primaryColor,),
                      ),
                    ),
                  ],
                ),
              ),
              
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    SizedBox(height: 10),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: produit.length, 
                      itemBuilder: (context, index) {
                        List<Widget> produitList = widget.drug.map((drug) {
                            final stock = widget.stock.firstWhere(
                              (s) => s.drugId == drug.id,
                              orElse: () => Stock(id: 0, drugId: drug.id, drugstoreId: 0, quantite: 0, prixUnitaire: 0),
                            );
                            final pharmacie = widget.drugstore.firstWhere(
                              (d) => d.id == stock.drugstoreId,
                              orElse: () => Drugstore(telephone: "", email_drugstore: "", id: 0, nom_drugstore: "", addresse: "", ville: "", localisation: ""),
                            );
                            return buildProductCard(
                              context,
                              drug.photo_drug,           
                              pharmacie.nom_drugstore, 
                              drug.nom_drug, 
                              stock.prixUnitaire,   
                              () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(builder: (context) => Detailspage(drug: drug, stock: stock, nompharma:pharmacie.nom_drugstore)),
                                );
                              },stock.id,drug.id
                            );
                          }).toList();
                          
                          Realindex prince=Realindex();
                          int realIndex=prince.realindex(index);
                          
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                realIndex>=produitList.length ? SizedBox() : produitList[realIndex],  
                                realIndex+1>produitList.length-1 ? SizedBox() : produitList[realIndex+1],                   
                            ],
                            ),
                          );
                      },
                    ),
                  ],
                ),
              ),
      
            ],
        ),
      ),
    );
  }
}