import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:mapharma/model/drug.model.dart';
import 'package:mapharma/model/drugstore.model.dart';
import 'package:mapharma/model/stock.model.dart';
import 'package:mapharma/pages/homepages/detailsdrugpage.dart';
import 'package:mapharma/pages/homepages/mappageunique.dart';
import 'package:mapharma/tools/builproductcard.dart';
import 'package:mapharma/tools/color.dart';
import 'package:mapharma/tools/realindex.dart';

class Detailsdrugstorepage extends StatefulWidget {
  final Drugstore drugstore;
  final List<Drug> drugs;
  final List<Stock> stocks;
  const Detailsdrugstorepage({required this.stocks,required this.drugs,required this.drugstore,super.key});

  @override
  State<Detailsdrugstorepage> createState() => _DetailsdrugstorepageState();
}

class _DetailsdrugstorepageState extends State<Detailsdrugstorepage> {
  LatLng parsePosition(String position) {
    // Vérifie si la position contient une virgule
    if (position.contains(',')) {
      // Sépare la chaîne en fonction de la virgule
      List<String> parts = position.split(',');

      // Convertit les deux parties en double
      double latitude = double.tryParse(parts[0].trim()) ?? 0.0;
      double longitude = double.tryParse(parts[1].trim()) ?? 0.0;

      // Appelle la fonction de retour avec les deux valeurs
      return LatLng(latitude, longitude);
    } else {
      // Si aucune virgule n'est trouvée, retourne deux valeurs par défaut
      return const LatLng(0.0, 0.0);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Détails : ${widget.drugstore.nom_drugstore}"),
        centerTitle: true,
      ),
      backgroundColor: fifthColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 400,
              child: MapScreenUnique(nom:widget.drugstore.nom_drugstore,localisation: parsePosition(widget.drugstore.localisation)),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Card(
                  color: thirdColor,
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.drugstore.nom_drugstore, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text("Ville : ${widget.drugstore.ville}"),
                        Text("Adresse : ${widget.drugstore.addresse}"),
                        Text("Téléphone : ${widget.drugstore.telephone}"),
                        Text("Email : ${widget.drugstore.email_drugstore}"),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left:16, right:16),
              child: const Text("Médicaments disponibles :", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            Container(
              width: MediaQuery.of(context).size.width,
              height: 300 * (widget.drugs.length.isEven ? (widget.drugs.length/2).toDouble() : (widget.drugs.length).toDouble()),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: widget.drugs.length, 
                        itemBuilder: (context, index) {
                          List<Widget> produitList = widget.drugs.map((drug) {
                              final stock = widget.stocks.firstWhere(
                                (s) => s.drugId == drug.id,
                                orElse: () => Stock(id: 0, drugId: drug.id, drugstoreId: 0, quantite: 0, prixUnitaire: 0),
                              );
                              return buildProductCard(
                                context,
                                drug.photo_drug,           
                                widget.drugstore.nom_drugstore, 
                                drug.nom_drug, 
                                stock.prixUnitaire,   
                                () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(builder: (context) => Detailspage(drug: drug, stock: stock, nompharma:widget.drugstore.nom_drugstore)),
                                  );
                                },
                                stock.id,drug.id
                              );
                            }).toList();
                            
                            Realindex prince=Realindex();
                            int realIndex=prince.realindex(index);
                            
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  realIndex>=produitList.length ? SizedBox() : produitList[realIndex],  
                                  realIndex+1>produitList.length-1 ? SizedBox() : produitList[realIndex+1],                   
                              ],
                              ),
                            );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
