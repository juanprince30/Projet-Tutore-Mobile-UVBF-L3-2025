import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mapharma/model/refresh.model.dart';
import 'package:mapharma/tools/address.dart';

//c'est dans le dossier repositoryu on cree les connexion avec le Backend, on y met les connexion htpp avec les erreur etc

class RefreshRepository{
  Future <Refresh>refresh(String? accessToken) async{
    var url="$address/auth/refresh";
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $accessToken",
    };

    try {
        http.Response response=await http.post(Uri.parse(url), headers: headers);
        print("response= ${response}");
        if(response.statusCode==200){
          Map<String, dynamic> result= jsonDecode(response.body);
          Refresh reponseToken=Refresh(accessToken: result["access_token"], message: result["message"]);
          return reponseToken;
        }
        else{
          Map<String, dynamic> result= jsonDecode(response.body);
          return throw('Error ${response.statusCode}: ${result["message"]}');
        }
    }catch(err){
      print("err= ${err}");
      return throw('err ${err.toString()}');
    }

  }
}