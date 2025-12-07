class Stock {
  final int id;
  final int quantite;
  final int prixUnitaire;
  final int drugId;
  final int drugstoreId;

  Stock({
    required this.id,
    required this.quantite,
    required this.prixUnitaire,
    required this.drugId,
    required this.drugstoreId,
  });

  factory Stock.fromJson(Map<String, dynamic> json) {
    return Stock(
      id: json['id'],
      quantite: json['quantite'],
      prixUnitaire: json['prix_unitaire'],
      drugId: json['drug_id'],
      drugstoreId: json['drugstore_id'],
    );
  }
}