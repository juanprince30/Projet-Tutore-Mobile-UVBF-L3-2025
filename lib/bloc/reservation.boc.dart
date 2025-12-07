import 'package:bloc/bloc.dart';
import 'package:mapharma/repository/reservation.repository.dart';

abstract class ReservationEvent{}

class SendReservationRequest extends ReservationEvent{
  final String? accessToken;
  final int id_drug;
  final int quantite;

  SendReservationRequest({ required this.id_drug,required this.quantite,required this.accessToken});
}

abstract class ReservationState{
  final String message;

  ReservationState({required this.message});
}

class ReservationInitialState extends ReservationState{
  ReservationInitialState():super(message: "");
  
}

class ReservationSuccessState extends ReservationState{
  ReservationSuccessState({required super.message});

}

class ReservationErrorState extends ReservationState{
  final String errorMessage;
  ReservationErrorState({required super.message, required this.errorMessage});
  


}

class ReservationLoadingState extends ReservationState{
  ReservationLoadingState({required super.message});

}

class ReservationBloc extends Bloc<ReservationEvent, ReservationState>{
  final ReservationRepository refreshRepository= ReservationRepository();
  late ReservationEvent lastEvent;

  ReservationBloc():super(ReservationInitialState()){
    on((SendReservationRequest event, emit) async{
      lastEvent= event;
      String currentLogin=state.message;
      emit(ReservationLoadingState(message: currentLogin));
      print('on lance loading');
      try {
        print('on lance try et on attends la reponse');
        String loginMessage =await refreshRepository.reservation(event.accessToken, event.id_drug, event.quantite);
        print('on lance recupere la reponse');
        currentLogin=loginMessage;
        emit(ReservationSuccessState(message: currentLogin));
        await Future.delayed(const Duration(seconds: 4), () {
          emit(ReservationInitialState());
          print('on emet initialstate après la connexion');
        });
        
        print('on emet loginsucces');
      } catch (err) {
        print('on recupere lerreur');
        emit(ReservationErrorState(errorMessage: err.toString(), message: state.message));
        await Future.delayed(const Duration(seconds: 4), () {
          emit(ReservationInitialState());
          print('on emet initialstate après erreur');
        });
      }
    });
  }

  
}


