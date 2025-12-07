import 'package:bloc/bloc.dart';
import 'package:mapharma/model/drug.model.dart';
import 'package:mapharma/model/drugstore.model.dart';
import 'package:mapharma/model/reservation.model.dart';
import 'package:mapharma/model/stock.model.dart';
import 'package:mapharma/model/user.model.dart';
import 'package:mapharma/repository/acceuil.repository.dart';

abstract class AcceuilEvent{}

class SendAcceuilRequest extends AcceuilEvent{
  final String? token;

  SendAcceuilRequest({required this.token});
}

abstract class AcceuilState{
  final User user ;
  final List<Drug> drug;
  final List<Drugstore> drugstore;
  final List<Stock> stock;
  final List<Reservation> reservation;
  final String message;

  AcceuilState({required this.user, required this.drug, required this.drugstore, required this.stock, required this.reservation, required this.message,});
}

class AcceuilInitialState extends AcceuilState{
  AcceuilInitialState():super(
    user: User(id: 0, prenom: "", name: "", email: "", photo: "", telephone: 0, ville: "", addresse: ""),
    drug: [],
    drugstore: [],
    reservation: [],
    stock: [],
    message: "",
  );
  
}

class AcceuilSuccessState extends AcceuilState{
  AcceuilSuccessState({required super.user, required super.drug, required super.drugstore, required super.stock, required super.reservation, required super.message});

}

class AcceuilErrorState extends AcceuilState{
  final String errorMessage;

  AcceuilErrorState({required this.errorMessage,required super.user, required super.drug, required super.drugstore, required super.stock, required super.reservation, required super.message});
}

class AcceuilLoadingState extends AcceuilState{
  AcceuilLoadingState({required super.user, required super.drug, required super.drugstore, required super.stock, required super.reservation, required super.message});

}

class AcceuilBloc extends Bloc<AcceuilEvent, AcceuilState>{
  final AcceuilRepository acceuilRepository= AcceuilRepository();
  late AcceuilEvent lastEvent;

  AcceuilBloc():super(AcceuilInitialState()){
    on((SendAcceuilRequest event, emit) async{
      lastEvent= event;
      User currentUser=state.user;
      List <Drug> currentDrug=state.drug;
      List <Drugstore> currentDrugstore=state.drugstore;
      List <Stock> currentStock=state.stock;
      List <Reservation> currentReservation=state.reservation;
      String currenMessage=state.message;
      emit(AcceuilLoadingState(user: currentUser, drug: currentDrug, drugstore: currentDrugstore, stock: currentStock, reservation: currentReservation, message: currenMessage));
      print('on lance loading');
      try {
        print('on lance try et on attends la reponse');
        Map<String, dynamic> reponse =await acceuilRepository.getAllinformation(event.token);
        print('on lance recupere la reponse');
        currentUser=reponse["user"];
        currentDrug=reponse["drugs"];
        currentDrugstore=reponse["drugstores"];
        currentStock=reponse["stocks"];
        currentReservation=reponse["reservations"];
        currenMessage=reponse["message"];
        emit(AcceuilSuccessState(user: currentUser, drug: currentDrug, drugstore: currentDrugstore, stock: currentStock, reservation: currentReservation, message: currenMessage));
        print('on emet loginsucces');
      } catch (err) {
        print('on recupere lerreur');
        emit(AcceuilErrorState(
          errorMessage: err.toString(), 
          user: User(id: 0, prenom: "", name: "", email: "", photo: "", telephone: 0, ville: "", addresse: ""),
          drug: [],
          drugstore: [],
          reservation: [],
          stock: [],
          message: "",
        ));
      }
    });
  }

  
}


