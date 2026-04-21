import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Set your Publishable Key
  Stripe.publishableKey = "PAST_YOU_PUBLISHABLE_KEY_HERE";

  // 2. Configure stripe setup
  await Stripe.instance.applySettings();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(useMaterial3: true),
      home: const PaymentScreen(),
    );
  }
}

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {

  Future<void> initPayment() async {
    try {
      // 3. Step: Initialize the payment sheet
      // In a real app, you get this 'clientSecret' from your backend
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: const SetupPaymentSheetParameters(
          paymentIntentClientSecret: 'PAST_YOU_CLIENT_SECRET_KEY_HERE', // Get from Stripe Dash or from backend
          merchantDisplayName: 'My Flutter Store',
          style: ThemeMode.light,
        ),
      );

      // 4. Step: Present the sheet to the user
      await Stripe.instance.presentPaymentSheet();

      // 5. Show Success message to user as Payment Successful!
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Payment Successful!')),
      );
    } catch (e) {
      if (kDebugMode) {
        print('Error: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stripe Sandbox')),
      body: Center(
        child: ElevatedButton(
          onPressed: initPayment,
          child: const Text('Pay Now'),
        ),
      ),
    );
  }
}