import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/bloc/acceuil.bloc.dart';
import 'package:mapharma/bloc/cart.bloc.dart';
import 'package:mapharma/bloc/reservation.boc.dart';
import 'package:mapharma/main.dart';
import 'package:mapharma/pages/homepages/basecheckconnexion.dart';
import 'package:mapharma/pages/homepages/deliverypage.dart';
import 'package:mapharma/tools/buildpayercard.dart';
import 'package:mapharma/tools/color.dart';

class Payerpage extends StatefulWidget {
  const Payerpage({super.key});

  @override
  State<Payerpage> createState() => _PayerpageState();
}

class _PayerpageState extends State<Payerpage> {

  Future<String?> get_token()async{
    String? accessToken = await storage.read(key: 'access_token');
    return accessToken;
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
            return Column(
              children: [
                Container(
                  padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top +10, bottom: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: (MediaQuery.of(context).size.width/3)-20,
                      ),
                      Center(
                          child: Text("Panier", style: TextStyle(fontFamily: "Gendy", fontSize: 20)),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 5.0),
                        child: GestureDetector(
                          onTap: () {
                            context.read<CartBloc>().add(ClearAllCart());
                          },
                          child: Text("Vider le Panier", style: TextStyle(color: Colors.grey),)
                        ),
                      )
                    ],
                  ),
                ),
                
                BlocBuilder<CartBloc, CartState>(
                  builder: (context, state){
                    if(state.carts.isEmpty){
                      return Container(
                        height: MediaQuery.of(context).size.height-200,
                        width: MediaQuery.of(context).size.width,
                        child: Center(
                          child: Text("Panier Vide"),
                        ),
                      );
                    }
                    else{
                      final bloc=context.read<CartBloc>();
                      return Column(
                        children: [
                          ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: state.carts.length, 
                            itemBuilder: (context, index) {
                              print(state.carts[index].drug_id);
                              print(state.carts[index].quantite);
                              return buildpayerCard(context,
                              state.carts[index].image,
                              state.carts[index].nom_drug,
                                (){
                                  setState(() {
                                    if(state.carts[index].quantite<10){
                                      state.carts[index].quantite=state.carts[index].quantite+1;
                                    }
                                  });
                                },
                                (){
                                  setState(() {
                                    if(state.carts[index].quantite>1){
                                      state.carts[index].quantite=state.carts[index].quantite-1;
                                    }
                                  });
                                },
                                state.carts[index].quantite,
                                state.carts[index].pu,
                                state.carts[index].drug_id,
                                (){
                                  bloc.add(RemovefromCart(drug_id: state.carts[index].drug_id));
                                },
                              );
                            },
                          ),
                          ElevatedButton(
                            onPressed: () async {
                              
                              final bloc = context.read<ReservationBloc>();
                              String? accessToken = await get_token();
                                if (await hasConnection()) {
                                  if (!mounted) return;
                                  for (final cart in state.carts) {
                                    bloc.add(SendReservationRequest(
                                      accessToken: accessToken,
                                      id_drug: cart.drug_id,
                                      quantite: cart.quantite,
                                    ));
                                  }
                                }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16), // Bord arrondi
                              ),
                            ),
                            child: BlocBuilder<ReservationBloc, ReservationState>(
                              builder:(context, state) {
                                if(state is ReservationLoadingState){
                                    return Container(
                                      margin: const EdgeInsets.all(5),
                                      child: const CircularProgressIndicator(
                                          color: fourthColor,
                                        ),
                                    );
                                  }
                                if(state is ReservationErrorState){
                                    print("etat error");
                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(state.errorMessage),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    });
                                    return Center(
                                      child: Container(
                                        margin: const EdgeInsets.all(5),
                                        child: const Text(
                                          'Payer',
                                          style: TextStyle(
                                            color: fourthColor,
                                            fontFamily: 'Gendy',
                                            fontSize: 16,
                                            ),
                                        ),
                                      ),
                                    );
                                  }
                                if(state is ReservationSuccessState){
                                  print("etat success");
                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(state.message.isNotEmpty
                                              ? state.message
                                              : 'Succès'),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                    });
                                    final navi=Navigator.of(context);
                                    Future.delayed(const Duration(seconds: 1), () {
                                      if (!mounted) return;
                                      navi.push(
                                        MaterialPageRoute(builder: (context)=> DeliveryPage())
                                      );
                                    });
                                  return Center(
                                    child: Container(
                                      margin: const EdgeInsets.all(5),
                                      child: const Text(
                                        'Payer',
                                        style: TextStyle(
                                          color: fourthColor,
                                          fontFamily: 'Gendy',
                                          fontSize: 16,
                                          ),
                                      ),
                                    ),
                                  );
                                }
                                if(state is ReservationInitialState){
                                  return Center(
                                    child: Container(
                                      margin: const EdgeInsets.all(5),
                                      child: const Text(
                                        'Payer',
                                        style: TextStyle(
                                          color: fourthColor,
                                          fontFamily: 'Gendy',
                                          fontSize: 16,
                                          ),
                                      ),
                                    ),
                                  );
                                }
                                return SizedBox();
                              }
                            ),
                          ),
                          SizedBox(height: 20,),
                        ],
                      );
                      
                    }
                  }
                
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