

import 'package:bloc/bloc.dart';
import 'package:mapharma/model/login.model.dart';
import 'package:mapharma/repository/login.repository.dart';

abstract class LoginEvent{}

class SendLoginRequest extends LoginEvent{
  final String email;
  final String password;

  SendLoginRequest({required this.email, required this.password});
}

abstract class LoginState{
  final Login login;

  LoginState({required this.login});
}

class LoginInitialState extends LoginState{
  LoginInitialState():super(login: Login(accessToken: "", message: ""));
  
}

class LoginSuccessState extends LoginState{
  LoginSuccessState({required super.login});

}

class LoginErrorState extends LoginState{
  final String errorMessage;
  LoginErrorState({required super.login, required this.errorMessage});
  


}

class LoginLoadingState extends LoginState{
  LoginLoadingState({required super.login});

}

class LoginBloc extends Bloc<LoginEvent, LoginState>{
  final LoginRepository loginRepository= LoginRepository();
  late LoginEvent lastEvent;

  LoginBloc():super(LoginInitialState()){
    on((SendLoginRequest event, emit) async{
      lastEvent= event;
      Login currentLogin=state.login;
      emit(LoginLoadingState(login: currentLogin));
      print('on lance loading');
      try {
        print('on lance try et on attends la reponse');
        Login loginMessage =await loginRepository.login(event.email, event.password);
        print('on lance recupere la reponse');
        currentLogin=loginMessage;
        emit(LoginSuccessState(login: currentLogin));
        await Future.delayed(const Duration(seconds: 4), () {
          emit(LoginInitialState());
          print('on emet initialstate après la connexion');
        });
        
        print('on emet loginsucces');
      } catch (err) {
        print('on recupere lerreur');
        emit(LoginErrorState(errorMessage: err.toString(), login: state.login));
        await Future.delayed(const Duration(seconds: 4), () {
          emit(LoginInitialState());
          print('on emet initialstate après erreur');
        });
      }
    });
  }

  
}


