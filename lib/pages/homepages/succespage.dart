// success_page.dart
import 'package:flutter/material.dart';
import 'package:mapharma/tools/color.dart';

class SuccessPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Succes"),
        centerTitle: true,
        backgroundColor: primaryColor,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_outline, color: primaryColor, size: 80),
            const SizedBox(height: 20),
            Text("Payement effectuer avec Succes!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
              child: const Text("Retour a l'acceuil"),
            )
          ],
        ),
      ),
    );
  }
}
