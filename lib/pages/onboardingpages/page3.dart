import 'package:flutter/material.dart';
import 'package:mapharma/tools/color.dart';

class Onbordingpage3 extends StatelessWidget {
  const Onbordingpage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: Image.asset(
              'assets/images/lady_big.jpg', // Assurez-vous que l'image est dans votre dossier d'assets
              fit: BoxFit.cover, // Pour couvrir tout l'écran
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
            ),
        ),
        const Positioned(
            bottom: 200,
            left: 40,
            right: 40,
            child: Column(
              children: [
                Text(
                  "Trouvez vos médicaments en un clic.",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Gendy',
                    color: fourthColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
        ),

      ],
    );
  }
}