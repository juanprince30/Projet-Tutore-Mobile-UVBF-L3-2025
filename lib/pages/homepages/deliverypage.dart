// delivery_page.dart
import 'package:flutter/material.dart';
import 'package:mapharma/pages/homepages/payementpage.dart';
import 'package:mapharma/tools/color.dart';


class DeliveryPage extends StatefulWidget {
  @override
  State<DeliveryPage> createState() => _DeliveryPageState();
}

class _DeliveryPageState extends State<DeliveryPage> {
  int selectedMethod = 0;

  final List<String> deliveryMethods = [
    'Passer recuperer a la Pharmacie',
    'Livraison Par la Poste',
    'Livraison par nos livreur',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildStepperAppBar(currentStep: 0),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text("Delivery method", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ...List.generate(deliveryMethods.length, (index) {
              return _deliveryOption(index);
            }),
            const Spacer(),
            _summaryRow(),
            const SizedBox(height: 16),
            _continueButton(context),
          ],
        ),
      ),
    );
  }

  AppBar _buildStepperAppBar({required int currentStep}) {
    final steps = ['Delivery', 'Payment', 'Success'];
    return AppBar(
      leading: IconButton(
        onPressed: (){
          Navigator.of(context).pop();
        },
        icon: Icon(Icons.arrow_back_ios, color: fourthColor)),
      backgroundColor: fifthColor,
      elevation: 0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(steps.length, (index) {
          return _stepIcon(steps[index], index <= currentStep);
        }),
      ),
      centerTitle: true,
    );
  }

  Widget _stepIcon(String title, bool isCompleted) {
    return Row(
      children: [
        Column(
          children: [
            Icon(
              isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
              color: isCompleted ? primaryColor : Colors.grey,
              size: 20,
            ),
            Text(
              title,
              style: TextStyle(
                color: isCompleted ? primaryColor : Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
        if (title != 'Success') const SizedBox(width: 20),
      ],
    );
  }

  Widget _deliveryOption(int index) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: selectedMethod == index ? primaryColor : Colors.grey.shade300),
        color: Colors.white,
      ),
      child: ListTile(
        leading: Icon(Icons.local_shipping, color: fourthColor),
        title: Text(deliveryMethods[index]),
        trailing: Radio(
          value: index,
          groupValue: selectedMethod,
          onChanged: (value) => setState(() => selectedMethod = value!),
          activeColor: primaryColor,
        ),
        onTap: () => setState(() => selectedMethod = index),
      ),
    );
  }

  Widget _summaryRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text("1 product", style: TextStyle(fontSize: 16)),
        Text("90,57 UAH", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _continueButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => PaymentPage()));
        },
        child: const Text("Continue", style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
