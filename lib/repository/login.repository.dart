import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mapharma/model/login.model.dart';
import 'package:mapharma/tools/address.dart';

//c'est dans le dossier repositoryu on cree les connexion avec le Backend, on y met les connexion htpp avec les erreur etc

class LoginRepository{
  Future <Login>login(String email, String password) async{
    var url="$address/auth/login";
    Map<String, String> headers = {
      "Content-Type": "application/json",
    };
    var identifiants={
      "email": email,
      "password": password,
    };

    try {
        http.Response response=await http.post(Uri.parse(url), headers: headers, body: json.encode(identifiants));
        print("response= ${response}");
        if(response.statusCode==200){
          Map<String, dynamic> result= jsonDecode(response.body);
          Login reponseToken=Login(accessToken: result["access_token"], message: result["message"]);
          return reponseToken;
        }
        else{
          Map<String, dynamic> result= jsonDecode(response.body);
          return throw('${result["message"]}');
        }
    }catch(err){
      print("err= ${err}");
      return throw('${err.toString()}');
    }

  }
}