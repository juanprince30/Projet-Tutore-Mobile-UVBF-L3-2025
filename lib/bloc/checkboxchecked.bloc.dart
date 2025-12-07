import 'package:bloc/bloc.dart';

abstract class CheckboxCheckedEvent{}

class CheckboxIsCheckEvent extends CheckboxCheckedEvent{}

class CheckboxIsNotCheckEvent extends CheckboxCheckedEvent{}

abstract class CheckboxCheckedState{
  final bool checked;

  CheckboxCheckedState({required this.checked});
}

class CheckboxIsCheckState extends CheckboxCheckedState{
  CheckboxIsCheckState({required super.checked});
}

class CheckboxIsNotCheckState extends CheckboxCheckedState{
  CheckboxIsNotCheckState({required super.checked});
}

class CheckboxCheckedInitialState extends CheckboxCheckedState{
  CheckboxCheckedInitialState():super(checked: false);
}

class CheckboxCheckedBloc extends Bloc<CheckboxCheckedEvent, CheckboxCheckedState>{
  CheckboxCheckedBloc():super(CheckboxCheckedInitialState()){
    on((CheckboxIsCheckEvent event, emit){
      if(state.checked==false){
        emit(CheckboxIsCheckState(checked: true));
      }
      else{
        emit(CheckboxIsCheckState(checked: state.checked));
      }
    });
    on((CheckboxIsNotCheckEvent event, emit){
      if(state.checked==true){
        emit(CheckboxIsNotCheckState(checked: false));
      }
      else{
        emit(CheckboxIsNotCheckState(checked: state.checked));
      }
    });
  }
  
}