import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mapharma/tools/address.dart';

class ReservationRepository{
  Future <String>reservation(String? accessToken, int id_drug, int quantite) async{
    var url="$address/auth/reservation";
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $accessToken",
    };
    var identifiants={
      "id_drug": id_drug,
      "quantite": quantite,
    };

    try {
        http.Response response=await http.post(Uri.parse(url), headers: headers, body: json.encode(identifiants));
        print("response= ${response}");
        if(response.statusCode==200){
          Map<String, dynamic> result= jsonDecode(response.body);
          return result["message"];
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