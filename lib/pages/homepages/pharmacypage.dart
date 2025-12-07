import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mapharma/bloc/acceuil.bloc.dart';
import 'package:mapharma/main.dart';
import 'package:mapharma/model/drug.model.dart';
import 'package:mapharma/model/stock.model.dart';
import 'package:mapharma/pages/homepages/detailsdrugstorepage.dart';
import 'package:mapharma/pages/homepages/mappage.dart';
import 'package:latlong2/latlong.dart';
import 'package:mapharma/tools/builpharmarcycard.dart';
import 'package:mapharma/tools/color.dart';

class Pharmacypage extends StatefulWidget {
  const Pharmacypage({super.key});

  @override
  State<Pharmacypage> createState() => _PharmacypageState();
}

class _PharmacypageState extends State<Pharmacypage> {
  List<dynamic> sortedDrugstore=[];
  LatLng parsePosition(String position) {
    // Vérifie si la position contient une virgule
    if (position.contains(',')) {
      // Sépare la chaîne en fonction de la virgule
      List<String> parts = position.split(',');

      // Convertit les deux parties en double
      double latitude = double.tryParse(parts[0].trim()) ?? 0.0;
      double longitude = double.tryParse(parts[1].trim()) ?? 0.0;

      // Appelle la fonction de retour avec les deux valeurs
      return LatLng(latitude, longitude);
    } else {
      // Si aucune virgule n'est trouvée, retourne deux valeurs par défaut
      return const LatLng(0.0, 0.0);
    }
  }

    LatLng? _myPosition;
    final Distance distance = Distance();


    // Fonction pour afficher la position initiale du marqueur
    void _showCurrentLocation() async {
      // Récupérer la position actuelle de l'utilisateur
      Position userPosition = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
       if (!mounted) return;
      setState(() {
        _myPosition = LatLng(userPosition.latitude, userPosition.longitude);
      });
    }

  @override
  void initState() {
      super.initState();
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await _checkPermission();
        _showCurrentLocation();
      });
    }

  Future<void> _checkPermission() async {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return;
      }
    }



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
            List<LatLng> localisations = state.drugstore
              .map((ds) => parsePosition(ds.localisation))
              .toList();

            List<String> nomDrugstores = state.drugstore
              .map((ds) => ds.nom_drugstore)
              .toList();

            List<double> distancesInKm = [];

            /* if (_myPosition != null) {
              distancesInKm = localisations.map((loc) {
                return distance.as(
                  LengthUnit.Kilometer, 
                  _myPosition!, 
                  loc,
                );
              }).toList();
            } */

           if (_myPosition != null) {
              List<Map<String, dynamic>> combinedList = [];

              for (int i = 0; i < state.drugstore.length; i++) {
                final dist = distance.as(LengthUnit.Kilometer, _myPosition!, localisations[i]);
                combinedList.add({
                  'drugstore': state.drugstore[i],
                  'localisation': localisations[i],
                  'distance': dist,
                });
              }

              // Trier par distance
              combinedList.sort((a, b) => a['distance'].compareTo(b['distance']));

              // Mettre à jour les listes triées
              sortedDrugstore= combinedList.map((e) => e['drugstore'] as dynamic).toList(); // attention: ici, state.drugstore est immuable normalement, donc mieux de créer une copie
              localisations = combinedList.map((e) => e['localisation'] as LatLng).toList();
              distancesInKm = combinedList.map((e) => e['distance'] as double).toList();
            }

            final List<dynamic> pharmaciesToDisplay = (sortedDrugstore.isNotEmpty) ? sortedDrugstore : state.drugstore;



            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top+10,left: 5, right: 5),
                  color: thirdColor,
                  height: 75,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.location_on, color: primaryColor,),
                          SizedBox(width: 8,),
                          Text("Ouagadougou, Burkina Faso", style: TextStyle(color: primaryColor,),),
                        ],
                      ),
                      Row(
                        children: [
                          Text("Choisir", style: TextStyle(color: primaryColor,),),
                          Icon(Icons.arrow_drop_down, color: primaryColor,)
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 400,
                  child: MapScreen(localisation: localisations, nomDrugstores: nomDrugstores)
                ),
                SizedBox(height: 10,),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 60,
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text("Pharmacies proches de vous", style: const TextStyle(fontSize: 20, fontFamily: "Gendy"),),
                        ),
                        Container(
                          margin: EdgeInsets.only(right: 10),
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
                      ],
                    )),
                ),
                Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: state.drugstore.length, 
                            itemBuilder: (context, index) {
                              List<Widget> produitList = pharmaciesToDisplay.map((drugstore) {
                              // Filtrer les stocks pour cette pharmacie
                              final List<Stock> stockOfThisPharmacy = state.stock
                                  .where((stock) => stock.drugstoreId == drugstore.id)
                                  .toList();

                              // Filtrer les médicaments qui ont un stock dans cette pharmacie
                              final List<Drug> drugsOfThisPharmacy = state.drug.where((drug) {
                                return stockOfThisPharmacy.any((stock) => stock.drugId == drug.id);
                              }).toList();
        

                              return buildPharmacyCard(
                                context,
                                drugstore.nom_drugstore,
                                drugstore.ville,
                                drugstore.addresse,
                                () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => Detailsdrugstorepage(
                                        drugstore: drugstore,
                                        drugs: drugsOfThisPharmacy,
                                        stocks: stockOfThisPharmacy,

                                      ),
                                    ),
                                  );
                                },
                                _myPosition != null && distancesInKm.length > index
                                  ? " ${distancesInKm[index].toStringAsFixed(2)} km "
                                  : " 0 km ", 
                                
                              );
                            }).toList();

                              
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: produitList[index],
                              );
                            },
                          ),
                        ),
                      ]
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