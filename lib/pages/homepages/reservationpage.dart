import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/bloc/acceuil.bloc.dart';
import 'package:mapharma/main.dart';
import 'package:mapharma/model/drug.model.dart';
import 'package:mapharma/model/stock.model.dart';
import 'package:mapharma/tools/buildreservationcard.dart';
import 'package:mapharma/tools/color.dart';

class Reservationpage extends StatefulWidget {
  const Reservationpage({super.key});

  @override
  State<Reservationpage> createState() => _ReservationpageState();
}

class _ReservationpageState extends State<Reservationpage> {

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
                Padding(
                  padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top+10),
                  child: Text("Historiques des Commande",style: const TextStyle(fontSize: 20, fontFamily: "Gendy", fontWeight: FontWeight.bold),),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      ListView.builder(
                        itemCount: state.reservation.length,
                        shrinkWrap: true,   
                        physics: NeverScrollableScrollPhysics(), 
                        itemBuilder: (context, index) {
                          final item = state.reservation[index];

                          
                          final stockItem = state.stock.firstWhere(
                            (s) => s.id == item.stockId,
                            orElse: () => Stock(id: 0, quantite: 0, prixUnitaire: 0, drugId: 0, drugstoreId: 0),
                          );

                          
                          final drugItem = stockItem != null ? state.drug.firstWhere(
                            (d) => d.id == stockItem.drugId,
                            orElse: () => Drug(id: 0, nom_drug: "", code_barre: "", photo_drug: "", description: ""),
                          ) : null;


                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: buildreservationCard(
                              item.dateReservation,
                              drugItem!.nom_drug,
                              item.quantiteReservation,
                              item.statutReservation=="valider" ? true : false,
                              item.statutReservation=="en cours" ? true : false,
                              item.statutReservation=="annuler" ? true : false,
                            ),
                          );
                        },
                      )


                      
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
