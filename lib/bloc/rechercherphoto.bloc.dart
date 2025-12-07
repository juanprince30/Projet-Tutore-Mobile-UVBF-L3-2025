

import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:mapharma/model/drug.model.dart';
import 'package:mapharma/model/rechercherphoto.model.dart';
import 'package:mapharma/repository/rechercherphoto.repository.dart';

abstract class RechercherPhotoEvent{}

class SendRechercherPhotoRequest extends RechercherPhotoEvent{
  final String? accessToken;
  final File imageFile;

  SendRechercherPhotoRequest({required this.imageFile ,required this.accessToken});
}

abstract class RechercherPhotoState{
  final String message;
  final List<Drug> drugFound;

  RechercherPhotoState({required this.drugFound,required this.message});
}

class RechercherPhotoInitialState extends RechercherPhotoState{
  RechercherPhotoInitialState():super(message: "", drugFound: []);
  
}

class RechercherPhotoSuccessState extends RechercherPhotoState{
  RechercherPhotoSuccessState({required super.drugFound, required super.message});

}

class RechercherPhotoErrorState extends RechercherPhotoState{
  final String errorMessage;

  RechercherPhotoErrorState({required this.errorMessage,required super.drugFound, required super.message});
  


}

class RechercherPhotoLoadingState extends RechercherPhotoState{
  RechercherPhotoLoadingState({required super.drugFound, required super.message});

}

class RechercherPhotoBloc extends Bloc<RechercherPhotoEvent, RechercherPhotoState>{
  final RechercherPhotoRepository refreshRepository= RechercherPhotoRepository();
  late RechercherPhotoEvent lastEvent;

  RechercherPhotoBloc():super(RechercherPhotoInitialState()){
    on((SendRechercherPhotoRequest event, emit) async{
      lastEvent= event;
      List<Drug> currentLogin=state.drugFound;
      emit(RechercherPhotoLoadingState(message: "",drugFound: currentLogin));
      print('on lance loading');
      try {
        print('on lance try et on attends la reponse');
        RechercherPhoto loginMessage =await refreshRepository.rechercherphoto(event.imageFile, event.accessToken);
        print('on lance recupere la reponse');
        emit(RechercherPhotoSuccessState(drugFound:loginMessage.drugfound, message: loginMessage.message));
    
        print('on emet loginsucces');
      } catch (err) {
        print('on recupere lerreur');
        emit(RechercherPhotoErrorState(errorMessage: err.toString(), message: state.message, drugFound: state.drugFound));
        
      }
    });
  }

  
}


