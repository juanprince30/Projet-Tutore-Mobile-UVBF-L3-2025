class Drugstore{
  final int id;
  final String nom_drugstore;
  final String addresse;
  final String ville;
  final String localisation;
  final String telephone;
  final String email_drugstore;

  Drugstore({required this.telephone, required this.email_drugstore,required this.id, required this.nom_drugstore, required this.addresse, required this.ville, required this.localisation});

  factory Drugstore.fromJson(Map<String, dynamic> json) {
    return Drugstore(
      id: json['id'],
      nom_drugstore: json['nom_drugstore'],
      addresse: json['addresse'],
      ville: json['ville'],
      localisation: json['localisation'],
      telephone: json['telephone'],
      email_drugstore: json['email_drugstore'],
    );
  }
}