class Cart{
  final int drug_id;
  final String image;
  final int stock_id ;
  final String nom_drug;
  final int pu;
  int quantite;

  Cart({required this.quantite,required this.image,required this.drug_id, required this.stock_id, required this.nom_drug, required this.pu});
}