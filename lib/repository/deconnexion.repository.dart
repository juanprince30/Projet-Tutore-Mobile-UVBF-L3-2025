import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mapharma/tools/address.dart';

class DeconnexionRepository{
  Future <String> deconnexion(String? token) async{
    var url="$address/auth/logout";
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      http.Response response=await http.post(Uri.parse(url), headers: headers);
      if(response.statusCode==200){
        Map<String, dynamic> result= jsonDecode(response.body);
        final message= result['message'];
        return message;
      }else{
        Map<String, dynamic> result= jsonDecode(response.body);
        return throw('Error ${response.statusCode}: ${result["message"]}');
      }
    } catch (err) {
      print("err= ${err}");
      return throw('err ${err.toString()}');
    }
  }
}