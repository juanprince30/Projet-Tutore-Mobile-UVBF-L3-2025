class User{
  final int id;
  final String name;
  final String prenom;
  final String email;
  final String? photo;
  final int? telephone;
  final String? ville;
  final String? addresse;

  User({ required this.id,required this.prenom,required this.name, required this.email, required this.photo, required this.telephone, required this.ville, required this.addresse});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      prenom: json['prenom'],
      name: json['name'],
      email: json['email'],
      photo: json['photo'],
      telephone: json['telephone'],
      ville: json['ville'],
      addresse: json['addresse'],
    );
  }
}