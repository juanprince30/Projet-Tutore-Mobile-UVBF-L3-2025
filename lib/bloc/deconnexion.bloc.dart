import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/repository/deconnexion.repository.dart';

// Abstract classes for Event and State
abstract class DeconnexionEvent {}

class GetDeconnexion extends DeconnexionEvent {
  final String? token;

  GetDeconnexion({ required this.token});
}

// Define states
abstract class DeconnexionState {}

class LoadingDeconnexionState extends DeconnexionState {}

class SuccessDeconnexionState extends DeconnexionState {
  final String message;

  SuccessDeconnexionState({
    required this.message,
  });
}

class ErrorDeconnexionState extends DeconnexionState {
  final String message;

  ErrorDeconnexionState({required this.message});
}

class InitialDeconnexionState extends DeconnexionState {}

class DeconnexionBloc extends Bloc<DeconnexionEvent, DeconnexionState>{
  final DeconnexionRepository deconnexionRepository= DeconnexionRepository();
  late DeconnexionEvent lastEvent;

  DeconnexionBloc():super(InitialDeconnexionState()){
    on((GetDeconnexion event, emit) async{
      try {
        String deconnexionMessage= await deconnexionRepository.deconnexion(event.token);
        emit(SuccessDeconnexionState(message: deconnexionMessage));
        await Future.delayed(const Duration(seconds: 4), () {
          emit(InitialDeconnexionState());
          print('on emet initialstate après la deconnexion');
        });
        
      } catch (error) {
        emit(ErrorDeconnexionState(message: "$error"));
        await Future.delayed(const Duration(seconds: 4), () {
          emit(InitialDeconnexionState());
          print('on emet initialstate après erreur');
        });
      }

    });
  }
}