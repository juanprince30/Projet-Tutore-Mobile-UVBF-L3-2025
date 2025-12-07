import 'package:mapharma/model/drug.model.dart';

class RechercherPhoto{
  final List<Drug> drugfound;
  final String message;

  RechercherPhoto({required this.drugfound, required this.message});

  factory RechercherPhoto.fromJson(Map<String, dynamic> json) {
    return RechercherPhoto(
      drugfound: (json['drugs'] as List)
          .map((item) => Drug.fromJson(item))
          .toList(),
      message: json['message'],
    );
  }
}