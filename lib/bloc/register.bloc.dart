import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/model/register.model.dart';
import 'package:mapharma/repository/register.repository.dart';

abstract class RegisterEvent{}

class SendRegisterRequest extends RegisterEvent{
  final String email;
  final String password;
  final String prenom;
  final String name;
  final String passwordConfirmation;

  SendRegisterRequest({required this.prenom,required this.email, required this.password, required this.name, required this.passwordConfirmation});

}

abstract class RegisterState{
  final Register register;

  RegisterState({required this.register});
}

class RegisterInitialState extends RegisterState {
  RegisterInitialState():super(register: Register(accessToken: "", message: ""));
}

class RegisterLoadingState extends RegisterState {
  RegisterLoadingState({required super.register});
}

class RegisterSuccessState extends RegisterState {
  RegisterSuccessState({required super.register});
}

class RegisterErrorState extends RegisterState {
  final String errorMessage;

  RegisterErrorState({required super.register, required this.errorMessage});

}


class RegisterBloc extends Bloc<RegisterEvent, RegisterState>{
  final RegisterRepository registerRepository= RegisterRepository();
  late RegisterEvent lastEvent;

  RegisterBloc():super(RegisterInitialState()){
    on((SendRegisterRequest event, emit) async{
      lastEvent= event;
      Register currentRegister=state.register;
      emit(RegisterLoadingState(register: currentRegister));
      print('on lance loading');
      try {
        print('on lance try et on attends la reponse');
        Register registerMessage =await registerRepository.register(event.email, event.password, event.name, event.prenom, event.passwordConfirmation);
        print('on lance recupere la reponse');
        currentRegister=registerMessage;
        emit(RegisterSuccessState(register: currentRegister));
        
        print('on emet loginsucces');
      } catch (err) {
        print('on recupere lerreur');
        emit(RegisterErrorState(errorMessage: err.toString(), register: state.register));
        await Future.delayed(const Duration(seconds: 4), () {
          emit(RegisterInitialState());
          print('on emet initialstate après erreur');
        });
      }
    });
  }

  
}


