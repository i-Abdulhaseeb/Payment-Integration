import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paymentintg/binding/payment_binding.dart';
import 'package:paymentintg/screens/payment_screen.dart';

void main() {
  runApp(
    GetMaterialApp(
      initialBinding: PaymentBinding(),
      home: PaymentScreen(),
      debugShowCheckedModeBanner: false,
    ),
  );
}
