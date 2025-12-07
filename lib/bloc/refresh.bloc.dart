

import 'package:bloc/bloc.dart';
import 'package:mapharma/model/refresh.model.dart';
import 'package:mapharma/repository/refresh.repository.dart';

abstract class RefreshEvent{}

class SendRefreshRequest extends RefreshEvent{
  final String? accessToken;

  SendRefreshRequest({required this.accessToken});
}

abstract class RefreshState{
  final Refresh refresh;

  RefreshState({required this.refresh});
}

class RefreshInitialState extends RefreshState{
  RefreshInitialState():super(refresh: Refresh(accessToken: "", message: ""));
  
}

class RefreshSuccessState extends RefreshState{
  RefreshSuccessState({required super.refresh});

}

class RefreshErrorState extends RefreshState{
  final String errorMessage;
  RefreshErrorState({required super.refresh, required this.errorMessage});
  


}

class RefreshLoadingState extends RefreshState{
  RefreshLoadingState({required super.refresh});

}

class RefreshBloc extends Bloc<RefreshEvent, RefreshState>{
  final RefreshRepository refreshRepository= RefreshRepository();
  late RefreshEvent lastEvent;

  RefreshBloc():super(RefreshInitialState()){
    on((SendRefreshRequest event, emit) async{
      lastEvent= event;
      Refresh currentLogin=state.refresh;
      emit(RefreshLoadingState(refresh: currentLogin));
      print('on lance loading');
      try {
        print('on lance try et on attends la reponse');
        Refresh loginMessage =await refreshRepository.refresh(event.accessToken);
        print('on lance recupere la reponse');
        currentLogin=loginMessage;
        emit(RefreshSuccessState(refresh: currentLogin));
        await Future.delayed(const Duration(seconds: 4), () {
          emit(RefreshInitialState());
          print('on emet initialstate après la connexion');
        });
        
        print('on emet loginsucces');
      } catch (err) {
        print('on recupere lerreur');
        emit(RefreshErrorState(errorMessage: err.toString(), refresh: state.refresh));
        await Future.delayed(const Duration(seconds: 4), () {
          emit(RefreshInitialState());
          print('on emet initialstate après erreur');
        });
      }
    });
  }

  
}


