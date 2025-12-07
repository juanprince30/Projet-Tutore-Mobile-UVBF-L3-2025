import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mapharma/model/user.model.dart';
import 'package:mapharma/model/reservation.model.dart';
import 'package:mapharma/model/drug.model.dart';
import 'package:mapharma/model/drugstore.model.dart';
import 'package:mapharma/model/stock.model.dart';
import 'package:mapharma/tools/address.dart';

//c'est dans le dossier repositoryu on cree les connexion avec le Backend, on y met les connexion htpp avec les erreur etc

class AcceuilRepository{
  Future <Map<String, dynamic>> getAllinformation(String? accessToken) async{
    var url="$address/auth/pharma";
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $accessToken",
    };

    try {
        http.Response response=await http.get(Uri.parse(url), headers: headers);
        print("response= ${response.body}");
        if(response.statusCode==200){
          Map<String, dynamic> result= jsonDecode(response.body);
          String reponseMessage=result["message"];
          List<Drug> reponsedrug = (result['drugs'] as List).map((e) => Drug.fromJson(e)).toList();
          List<Drugstore> reponsedrugstores = (result['drugstore'] as List).map((e) => Drugstore.fromJson(e)).toList();
          List<Stock> reponsestocks = (result['stocks'] as List).map((e) => Stock.fromJson(e)).toList();
          List<Reservation> reponsereservations = (result['reservation'] as List).map((e) => Reservation.fromJson(e)).toList();
          User reponseusers = (User.fromJson(result['user']));


          Map<String, dynamic> finalReponse = {
            "message": reponseMessage,
            "drugs": reponsedrug,
            "drugstores": reponsedrugstores,
            "stocks": reponsestocks,
            "reservations": reponsereservations,
            "user": reponseusers,
          };
          
          return finalReponse;
        }
        else{
          Map<String, dynamic> result= jsonDecode(response.body);
          return throw('Error ${response.statusCode}: ${result["message"]}');
        }
    }catch(err){
      print("err= $err");
      return throw('${err.toString()}');
    }

  }
}