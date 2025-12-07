import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/bloc/rechercherphoto.bloc.dart';
import 'package:mapharma/main.dart';
import 'package:mapharma/model/drug.model.dart';
import 'package:mapharma/model/drugstore.model.dart';
import 'package:mapharma/model/stock.model.dart';
import 'package:mapharma/pages/homepages/basecheckconnexion.dart';
import 'package:mapharma/pages/homepages/detailsdrugpage.dart';
import 'package:mapharma/tools/builproductcard.dart';
import 'package:mapharma/tools/color.dart';
import 'package:mapharma/tools/realindex.dart';
import 'package:image_picker/image_picker.dart';


class Searchpage extends StatefulWidget {
  final List<Drug> drugs;
  final List<Stock> stocks;
  final List<Drugstore> drugstore;
  const Searchpage({required this.drugs, required this.stocks, required this.drugstore,super.key});

  @override
  State<Searchpage> createState() => _SearchpageState();
}

class _SearchpageState extends State<Searchpage> {
  final ImagePicker picker = ImagePicker();
  String imagePath = "";
  XFile? image;
  TextEditingController searchController = TextEditingController();
  List<Drug> filteredDrugs = [];

  void addImage(File image) async{
    final bloc=context.read<RechercherPhotoBloc>();
    if (await hasConnection()) {
      if (!mounted) return;
      String? accessToken = await storage.read(key: 'access_token');
      String? tokenSavedAt = await storage.read(key: 'token_saved_at');

      if (accessToken == null || accessToken.isEmpty || tokenSavedAt == null) {
        return;
      }
      
      if (!mounted) return;
      bloc.add(SendRechercherPhotoRequest(imageFile: image,accessToken: accessToken));

    }
  }
  
  void _showFilterOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: thirdColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Wrap(
            children: [
              Text("Filtrer Selon :", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: fourthColor)),
              ListTile(
                leading: Icon(Icons.abc, color: fourthColor),
                title: Text('Nom du médicament', style: TextStyle(color: fourthColor)),
                onTap: () {
                  setState(() {
                    filteredDrugs.sort((a, b) => a.nom_drug.compareTo(b.nom_drug));
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.local_pharmacy, color: fourthColor),
                title: Text('Nom de la pharmacie', style: TextStyle(color: fourthColor)),
                onTap: () {
                  setState(() {
                    filteredDrugs.sort((a, b) {
                      final pharmA = widget.stocks.firstWhere((s) => s.drugId == a.id, orElse: () => Stock(id: 0, drugId: 0, drugstoreId: 0, quantite: 0, prixUnitaire: 0));
                      final pharmB = widget.stocks.firstWhere((s) => s.drugId == b.id, orElse: () => Stock(id: 0, drugId: 0, drugstoreId: 0, quantite: 0, prixUnitaire: 0));
                      final nameA = widget.drugstore.firstWhere((d) => d.id == pharmA.drugstoreId, orElse: () => Drugstore(id: 0, nom_drugstore: '', addresse: '', ville: '', localisation: '', telephone: '', email_drugstore: '')).nom_drugstore;
                      final nameB = widget.drugstore.firstWhere((d) => d.id == pharmB.drugstoreId, orElse: () => Drugstore(id: 0, nom_drugstore: '', addresse: '', ville: '', localisation: '', telephone: '', email_drugstore: '')).nom_drugstore;
                      return nameA.compareTo(nameB);
                    });
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.arrow_upward, color: fourthColor),
                title: Text('Prix : du moins cher au plus cher', style: TextStyle(color: fourthColor)),
                onTap: () {
                  setState(() {
                    filteredDrugs.sort((a, b) {
                      final stockA = widget.stocks.firstWhere((s) => s.drugId == a.id, orElse: () => Stock(id: 0, drugId: 0, drugstoreId: 0, quantite: 0, prixUnitaire: 0));
                      final stockB = widget.stocks.firstWhere((s) => s.drugId == b.id, orElse: () => Stock(id: 0, drugId: 0, drugstoreId: 0, quantite: 0, prixUnitaire: 0));
                      return stockA.prixUnitaire.compareTo(stockB.prixUnitaire);
                    });
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.arrow_downward, color: fourthColor),
                title: Text('Prix : du plus cher au moins cher', style: TextStyle(color: fourthColor)),
                onTap: () {
                  setState(() {
                    filteredDrugs.sort((a, b) {
                      final stockA = widget.stocks.firstWhere((s) => s.drugId == a.id, orElse: () => Stock(id: 0, drugId: 0, drugstoreId: 0, quantite: 0, prixUnitaire: 0));
                      final stockB = widget.stocks.firstWhere((s) => s.drugId == b.id, orElse: () => Stock(id: 0, drugId: 0, drugstoreId: 0, quantite: 0, prixUnitaire: 0));
                      return stockB.prixUnitaire.compareTo(stockA.prixUnitaire);
                    });
                  });
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
}

void _showCameraOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: thirdColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Wrap(
            children: [
              ListTile(
                leading: Icon(Icons.photo_camera, color: fourthColor),
                title: Text('Camera', style: TextStyle(color: fourthColor)),
                onTap: () async{
                  final image_ = await picker.pickImage
                  (source: ImageSource.camera);
                      
                  setState(() {
                   if(image_ != null){
                     image = image_;
                     imagePath = image!.path;
                     File file = File(imagePath);
                     addImage(file);
                     imagePath="";
                     image=null;
                   }
                  });
                  if (!mounted) return;
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.photo, color: fourthColor),
                title: Text('Gallerie', style: TextStyle(color: fourthColor)),
                onTap: () async{
                  final image_ = await picker.pickImage
                  (source: ImageSource.gallery);
                      
                  setState(() {
                   if(image_ != null){
                     image = image_;
                     imagePath = image!.path;
                     File file = File(imagePath);
                     addImage(file);
                     imagePath="";
                     image=null;
                   }
                  });
                  if (!mounted) return;
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
}


  @override
  void initState() {
    super.initState();
    // Au départ, on affiche tous les médicaments
    filteredDrugs = widget.drugs;
  }
  void _filterDrugs(String query) {
    setState(() {
      filteredDrugs = widget.drugs
          .where((drug) =>
              drug.nom_drug.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fifthColor,
      appBar: AppBar(
        title: Text("Recherche"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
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
                        onChanged: _filterDrugs,
                        autofocus: true,
                        controller: searchController,
                        keyboardType: TextInputType.text,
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
                      onTap: () => _showFilterOptions(context),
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
                      onTap: () => _showCameraOptions(context),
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
          Expanded(
            child: filteredDrugs.isEmpty
                ? const Center(child: Text("Aucun médicament trouvé"))
                : BlocListener<RechercherPhotoBloc, RechercherPhotoState>(
                    listener: (context, state) async {
                      if (state is RechercherPhotoSuccessState) {
                        setState(() {
                          filteredDrugs=state.drugFound;
                        });
                      }
                  
                      if (state is RechercherPhotoErrorState) {
                        
                        
                      }
                    },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                      child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: filteredDrugs.length, 
                            itemBuilder: (context, index) {
                              List<Widget> produitList = filteredDrugs.map((drug) {
                                  final stock = widget.stocks.firstWhere(
                                    (s) => s.drugId == drug.id,
                                    orElse: () => Stock(
                                      id: 0,
                                      drugId: drug.id,
                                      drugstoreId: 0,
                                      quantite: 0,
                                      prixUnitaire: 0,
                                    ),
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
                    ),
                ),
          ),
        ],
      ),
    );
  }
}