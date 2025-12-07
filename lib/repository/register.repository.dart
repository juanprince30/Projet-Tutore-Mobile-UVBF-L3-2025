import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mapharma/model/register.model.dart';
import 'package:mapharma/tools/address.dart';

//c'est dans le dossier repositoryu on cree les connexion avec le Backend, on y met les connexion htpp avec les erreur etc

class RegisterRepository{
  Future <Register> register(String email, String password, String name, String prenom,String passwordConfirmation) async{
    var url="$address/auth/register";
    Map<String, String> headers = {
      "Content-Type": "application/json",
    };
    var identifiants={
      "name": name,
      "email": email,
      "password": password,
      "prenom": prenom,
      "password_confirmation": passwordConfirmation,
    };

    try {
        http.Response response=await http.post(Uri.parse(url), headers: headers, body: json.encode(identifiants));
        print("response= ${response.body}");
        if(response.statusCode==200){
          Map<String, dynamic> result= jsonDecode(response.body);
          Register reponseToken=Register(accessToken: result["access_token"], message: result["message"]);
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