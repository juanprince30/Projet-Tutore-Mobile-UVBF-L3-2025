import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:mapharma/model/rechercherphoto.model.dart';
import 'package:mapharma/tools/address.dart';
import 'package:path/path.dart';

class RechercherPhotoRepository {
  Future<RechercherPhoto> rechercherphoto(File imageFile, String? accessToken) async {
    var url = Uri.parse("$address/auth/image_search");

    try {
      var request = http.MultipartRequest('POST', url);

      // Ajouter l'en-tête Authorization
      request.headers['Authorization'] = 'Bearer $accessToken';

      // Ajouter le fichier image
      request.files.add(
        await http.MultipartFile.fromPath(
          'photo', // Nom du champ attendu par l'API
          imageFile.path,
          filename: basename(imageFile.path),
        ),
      );

      // Envoyer la requête
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      print("response= ${response.body}");
      print(" body = ${response.body}");

      if (response.statusCode == 200) {
        Map<String, dynamic> result = jsonDecode(response.body);
        print(" body = ${result['body']}");
        return RechercherPhoto.fromJson(result); // adapte selon ton model
      } else {
        Map<String, dynamic> result = jsonDecode(response.body);
        throw ('${result["message"]}');
      }
    } catch (err) {
      print("err= $err");
      throw ('${err.toString()}');
    }
  }
}
