import 'package:bloc/bloc.dart';

abstract class PasswordVisibilityEvent{}

class PasswordVisibleEvent extends PasswordVisibilityEvent{

}

class PasswordNotVisibleEvent extends PasswordVisibilityEvent{

}

class PasswordVisibilityState{
  final bool visibily;

  PasswordVisibilityState({required this.visibily});
}

class PasswordVisibleState extends PasswordVisibilityState{
  PasswordVisibleState({required super.visibily});
}

class PasswordNotVisibleState extends PasswordVisibilityState{
  PasswordNotVisibleState({required super.visibily});
  
}

class PasswordVisibilityInitialState extends PasswordVisibilityState{
  PasswordVisibilityInitialState():super(visibily: true);
  
}

class PasswordVisibilityBloc extends Bloc<PasswordVisibilityEvent, PasswordVisibilityState>{
  PasswordVisibilityBloc():super(PasswordVisibilityInitialState()){
    on((PasswordVisibleEvent event, emit){
      if(state.visibily==true){
        emit(PasswordVisibleState(visibily: false));
      }
      else{
        emit(PasswordVisibleState(visibily: state.visibily));
      }
    });
    on((PasswordNotVisibleEvent event, emit){
      if(state.visibily==false){
        emit(PasswordNotVisibleState(visibily: true));
      }
      else{
        emit(PasswordNotVisibleState(visibily: state.visibily));
      }
    });
  }
  
}