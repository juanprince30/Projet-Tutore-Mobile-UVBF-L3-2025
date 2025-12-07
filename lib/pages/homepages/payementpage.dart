// payment_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/bloc/cart.bloc.dart';
import 'package:mapharma/pages/homepages/succespage.dart';
import 'package:mapharma/tools/color.dart';

class PaymentPage extends StatefulWidget {
  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  int selectedMethod = 0;

  final List<Map<String, dynamic>> paymentMethods = [
    {
      "icon": Icons.credit_card,
      "title": "Carte Bancaire",
      "subtitle": "Ecobank, CorisBank, SankMoney...",
    },
    {
      "icon": Icons.phone_android,
      "title": "Mobile money",
      "subtitle": "Orange Money, Moov money, MTN...",
    },
    {
      "icon": Icons.account_balance_wallet,
      "title": "Google Pay",
      "subtitle": "john.doe@gmail.com",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildStepperAppBar(currentStep: 1),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ...List.generate(paymentMethods.length, (index) {
              final method = paymentMethods[index];
              return _buildPaymentCard(index, method);
            }),
            const Spacer(),
            _summaryRow(),
            const SizedBox(height: 16),
            _payButton(context),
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
      backgroundColor: Colors.transparent,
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

  Widget _buildPaymentCard(int index, Map<String, dynamic> method) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: selectedMethod == index ? primaryColor : Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
        color: thirdColor,
      ),
      child: ListTile(
        leading: Icon(method["icon"], color: fourthColor),
        title: Text(method["title"], style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(method["subtitle"]),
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
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        int totalPrice = state.carts.fold(0, (sum, item) => sum + (item.pu * item.quantite));
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("${state.carts.length} produit (s)", style: TextStyle(fontSize: 16)),
            Text("$totalPrice Fcfa ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        );
      },
    );
  }

  Widget _payButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () async {
          Navigator.push(context, MaterialPageRoute(builder: (_) => SuccessPage()));
        },
        child: const Text("Payer", style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
