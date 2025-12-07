class Drug{
  final int id;
  final String nom_drug;
  final String code_barre;
  final String photo_drug;
  final String description;

  Drug({required this.id, required this.nom_drug, required this.code_barre, required this.photo_drug, required this.description});

  factory Drug.fromJson(Map<String, dynamic> json) {
    return Drug(
      id: json['id'],
      nom_drug: json['nom_drug'],
      code_barre: json['code_barre'],
      photo_drug: json['photo_drug'],
      description: json['description'],
    );
  }
}