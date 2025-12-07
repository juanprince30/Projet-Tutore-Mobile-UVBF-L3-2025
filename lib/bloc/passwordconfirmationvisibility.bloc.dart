import 'package:bloc/bloc.dart';

abstract class PasswordConfirmationVisibilityEvent{}

class PasswordConfirmationVisibleEvent extends PasswordConfirmationVisibilityEvent{

}

class PasswordConfirmationNotVisibleEvent extends PasswordConfirmationVisibilityEvent{

}

class PasswordConfirmationVisibilityState{
  final bool visibily;

  PasswordConfirmationVisibilityState({required this.visibily});
}

class PasswordConfirmationVisibleState extends PasswordConfirmationVisibilityState{
  PasswordConfirmationVisibleState({required super.visibily});
}

class PasswordConfirmationNotVisibleState extends PasswordConfirmationVisibilityState{
  PasswordConfirmationNotVisibleState({required super.visibily});
  
}

class PasswordConfirmationVisibilityInitialState extends PasswordConfirmationVisibilityState{
  PasswordConfirmationVisibilityInitialState():super(visibily: true);
  
}

class PasswordConfirmationVisibilityBloc extends Bloc<PasswordConfirmationVisibilityEvent, PasswordConfirmationVisibilityState>{
  PasswordConfirmationVisibilityBloc():super(PasswordConfirmationVisibilityInitialState()){
    on((PasswordConfirmationVisibleEvent event, emit){
      if(state.visibily==true){
        emit(PasswordConfirmationVisibleState(visibily: false));
      }
      else{
        emit(PasswordConfirmationVisibleState(visibily: state.visibily));
      }
    });
    on((PasswordConfirmationNotVisibleEvent event, emit){
      if(state.visibily==false){
        emit(PasswordConfirmationNotVisibleState(visibily: true));
      }
      else{
        emit(PasswordConfirmationNotVisibleState(visibily: state.visibily));
      }
    });
  }
  
}