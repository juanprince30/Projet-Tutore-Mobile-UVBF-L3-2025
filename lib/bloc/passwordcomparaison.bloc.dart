import 'package:bloc/bloc.dart';

abstract class PasswordComparaisonEvent{
  final String passwordI;
  final String passwordII;

  PasswordComparaisonEvent({required this.passwordI, required this.passwordII});
}

class PasswordResultComparaisonEvent extends PasswordComparaisonEvent{
  PasswordResultComparaisonEvent({required super.passwordI, required super.passwordII});
  
}

abstract class PasswordComparaisonState{
  final bool egal;
  final String message;

  PasswordComparaisonState({required this.message,required this.egal});
}

class PasswordResultComparaisonEgalState extends PasswordComparaisonState{
  PasswordResultComparaisonEgalState({required super.message,required super.egal});
}

class PasswordComparaisonInitialState extends PasswordComparaisonState{
  PasswordComparaisonInitialState():super(message: "Les mots de passe ne correspondent pas" ,egal: false);
  
}
class PasswordComparaisonBloc extends Bloc<PasswordComparaisonEvent, PasswordComparaisonState>{
  PasswordComparaisonBloc():super(PasswordComparaisonInitialState()){
    on((PasswordComparaisonEvent event, emit){
      if(event.passwordI==event.passwordII){
        emit(PasswordResultComparaisonEgalState(message: "",egal: true));
      }
      else{
        emit(PasswordResultComparaisonEgalState(message: "Les mots de passe ne correspondent pas",egal: false));
      }
    });
  }
  
}