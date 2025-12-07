import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/bloc/acceuil.bloc.dart';
import 'package:mapharma/main.dart';
import 'package:mapharma/tools/color.dart';

class ReservationpageVide extends StatefulWidget {
  const ReservationpageVide({super.key});

  @override
  State<ReservationpageVide> createState() => _ReservationpageVideState();
}

class _ReservationpageVideState extends State<ReservationpageVide> {
  bool isReservationConfirmed = false; // simulate admin confirmation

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
                      Center(
                        child: Image.asset("assets/images/reservation.png"),
                      ),
                      SizedBox(height: 20,),
                      Center(
                        child: Text("Aucune Reservation faites", textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontFamily: "Gendy"),),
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
