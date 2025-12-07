import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/bloc/acceuil.bloc.dart';
import 'package:mapharma/main.dart';
import 'package:mapharma/model/drugstore.model.dart';
import 'package:mapharma/model/stock.model.dart';
import 'package:mapharma/pages/homepages/allproductpage.dart';
import 'package:mapharma/pages/homepages/detailsdrugpage.dart';
import 'package:mapharma/pages/homepages/profilpage.dart';
import 'package:mapharma/pages/homepages/searchpage.dart';
import 'package:mapharma/tools/address.dart';
import 'package:mapharma/tools/builproductcard.dart';
import 'package:mapharma/tools/color.dart';
import 'package:mapharma/tools/realindex.dart';

class Accueilpage extends StatefulWidget {
  const Accueilpage({super.key});

  @override
  State<Accueilpage> createState() => _AccueilpageState();
}

class _AccueilpageState extends State<Accueilpage> {
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    
    return SingleChildScrollView(
      child: BlocBuilder<AcceuilBloc, AcceuilState>(
        builder:(context, state) {
          if(state is AcceuilLoadingState){
            return SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: CircularProgressIndicator(
                      color: fourthColor,
                    ),
                  ),
                ],
              ),
            );
          }
          if(state is AcceuilSuccessState){
            return Column(
              children: [
                Padding(padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top+10),),
                Container(
                  padding: EdgeInsets.only(left: 8, right: 8),
                  width: MediaQuery.of(context).size.width,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: (MediaQuery.of(context).size.width*3)/4,
                            child: Text("Salut, ${state.user.name} ${state.user.prenom}!", style: const TextStyle(fontSize: 20, fontFamily: "Gendy", fontWeight: FontWeight.bold),)),
                          
                          const Text("Comment allez-vous?", style: TextStyle(fontSize: 14, fontFamily: "GTWalsheimProLight", fontWeight: FontWeight.normal),),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => Profilpage(user: state.user,),));
                        },
                        child: CircleAvatar(
                              backgroundImage: state.user.photo == null || state.user.photo == "" 
                                ? const AssetImage("assets/images/bg_2.jpg") 
                                : NetworkImage("$addressSansApi/storage/${state.user.photo}"), 
                              radius: 25.0,
                            ),
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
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
                                drugs: state.drug,
                                drugstore: state.drugstore,
                                stocks: state.stock,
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
                                  drugs: state.drug,
                                  drugstore: state.drugstore,
                                  stocks: state.stock,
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
                                  drugs: state.drug,
                                  drugstore: state.drugstore,
                                  stocks: state.stock,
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
                Container(
                  margin: EdgeInsets.only(left: 8, right: 8),
                  width: MediaQuery.of(context).size.width,
                  height: 170,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Categories", style: const TextStyle(fontSize: 20, fontFamily: "Gendy",),),
                          Text(
                              "Voir tout",
                              style: TextStyle(
                                fontSize: 14, 
                                fontFamily: "GTWalsheimProLight", 
                                fontWeight: FontWeight.normal,
                                color: primaryColor,
                                decoration: TextDecoration.underline,
                                decorationColor: primaryColor,  // Couleur du souligné
                                decorationThickness: 2,
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Container(
                                width: 75,
                                height: 75,
                                decoration: BoxDecoration(
                                  color: thirdColor,
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Image.asset("assets/images/pilules.png", color: primaryColor,),
                                ),
                              ),
                              SizedBox(
                                width: 80,
                                height: 40,
                                child: Text("Medicaments et Pilules", style: TextStyle(fontSize: 12, fontFamily: "GTWalsheimProLight", fontWeight: FontWeight.normal),textAlign: TextAlign.center,)),
                            ],
                          ),
                          Column(
                            children: [
                              Container(
                                width: 75,
                                height: 75,
                                decoration: BoxDecoration(
                                  color: thirdColor,
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Image.asset("assets/images/vitamines.png", color: primaryColor,),
                                ),
                              ),SizedBox(
                                width: 80,
                                height: 40,
                                child: Text("Vitamines et Mineraux", style: TextStyle(fontSize: 12, fontFamily: "GTWalsheimProLight", fontWeight: FontWeight.normal, ), textAlign: TextAlign.center,)),
                            ],
                          ),
                          Column(
                            children: [
                              Container(
                                width: 75,
                                height: 75,
                                decoration: BoxDecoration(
                                  color: thirdColor,
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Image.asset("assets/images/maquillage-mascara.png", color: primaryColor,),
                                ),
                              ),SizedBox(
                                width: 80,
                                height: 40,
                                child: Text("Produits de Beaute", style: TextStyle(fontSize: 12, fontFamily: "GTWalsheimProLight", fontWeight: FontWeight.normal), textAlign: TextAlign.center,)),
                            ],
                          ),
                          Column(
                            children: [
                              Container(
                                width: 75,
                                height: 75,
                                decoration: BoxDecoration(
                                  color: thirdColor,
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Image.asset("assets/images/proteines.png", color: primaryColor,),
                                ),
                              ),SizedBox(
                                width: 80,
                                height: 40,
                                child: Text("Sports et Bien-etre", style: TextStyle(fontSize: 12, fontFamily: "GTWalsheimProLight", fontWeight: FontWeight.normal), textAlign: TextAlign.center,)),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Titre
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Produits Suggérés", style: const TextStyle(fontSize: 20, fontFamily: "Gendy")),
                          GestureDetector(
                            onTap: (){
                              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Allproductpage(drug: state.drug, drugstore: state.drugstore, stock: state.stock)));
                            },
                            child: Text(
                              "Voir tout",
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: "GTWalsheimProLight",
                                fontWeight: FontWeight.normal,
                                color: primaryColor,
                                decoration: TextDecoration.underline,
                                decorationColor: primaryColor,
                                decorationThickness: 2,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: 6, 
                        itemBuilder: (context, index) {
                          final lastDrugs = state.drug.length > 6
                            ? state.drug.sublist(state.drug.length - 6)
                            : state.drug;
                          
                          List<Widget> produitList = lastDrugs.map((drug) {
                            final stock = state.stock.firstWhere(
                              (s) => s.drugId == drug.id,
                              orElse: () => Stock(id: 0, drugId: drug.id, drugstoreId: 0, quantite: 0, prixUnitaire: 0),
                            );
                            final pharmacie = state.drugstore.firstWhere(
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
          );
          }
          
          if (state is AcceuilErrorState){
            return SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Center(child: Text('Erreur de Chagement de la Page!', style: TextStyle(color: Colors.red),)),
                  Center(child: Text(state.message, style: const TextStyle(color: Colors.red),)),
                  ElevatedButton(
                    onPressed: ()async{
                      final bloc=context.read<AcceuilBloc>();
                      String? accessToken = await storage.read(key: 'access_token');
                      if (!mounted) return;
                      bloc.add(SendAcceuilRequest(token: accessToken));
                    }, 
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16), // Bord arrondi
                      ),
                    ),
                    child: const Text("Reesayer", style: TextStyle(fontFamily: "Gendy", color: secondaryColor, fontSize: 15),),
                  ),
                ],
              ),
            );

          }
          return Container();
        },
      ),
    );
  }
}