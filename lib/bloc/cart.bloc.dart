import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/model/cart.mOdel.dart';
import 'package:mapharma/repository/deconnexion.repository.dart';

// Abstract classes for Event and State
abstract class CartEvent {}

class AddtoCart extends CartEvent {
  final Cart cart;

  AddtoCart({ required this.cart});
}

class EditCart extends CartEvent{
  final int drug_id;
  final int quantite;

  EditCart({ required this.quantite,required this.drug_id});
}

class RemovefromCart extends CartEvent {
  final int drug_id;

  RemovefromCart({ required this.drug_id});
}

class ClearAllCart extends CartEvent {}


class CartState {
  final List<Cart> carts;
  CartState({required this.carts});
}

class CartBloc extends Bloc<CartEvent, CartState>{
  final DeconnexionRepository deconnexionRepository= DeconnexionRepository();
  late CartEvent lastEvent;

  CartBloc():super(CartState(carts: [])){
    on((AddtoCart event, emit) async{
      try {
        final updated=List<Cart>.from(state.carts)..add(event.cart);
        emit(CartState(carts:updated));
      } catch (error) {
        
      }

    });
    on((RemovefromCart event, emit) async{
      try {
        final updated=state.carts.where((cart) =>cart.drug_id !=event.drug_id).toList();     
        emit(CartState(carts:updated));
        
      } catch (error) {
        
      }

    });
    on((ClearAllCart event, emit) async{
      try {
        emit(CartState(carts:[]));
      } catch (error) {
        
      }

    });
    on((EditCart event, emit) async{
      try {
        Cart c=state.carts.firstWhere((cart) =>cart.drug_id ==event.drug_id);  
        c.quantite=event.quantite;   

        final updated=state.carts.where((cart) =>cart.drug_id !=event.drug_id).toList();     
        emit(CartState(carts:updated));
        
      } catch (error) {
        
      }

    });
  }
}