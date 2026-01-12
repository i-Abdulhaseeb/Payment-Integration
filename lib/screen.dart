import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paymentintg/controller/payment_controller.dart';

class Screen extends GetView<PaymentController> {
  const Screen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(223, 255, 255, 255),
      appBar: AppBar(
        title: Center(
          child: Text(
            "Payment Demo",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Center(
        child: Card(
          elevation: 8,
          child: Container(
            height: 300,
            width: 300,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Column(
                children: [
                  Icon(
                    Icons.wallet,
                    color: const Color.fromARGB(255, 5, 139, 249),
                    size: 32,
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Secure Payment",
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 22),
                  ),
                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      "Click the button below to start the payment and test the flow.",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Color(0xFF555555),
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 11),
                      child: ElevatedButton(
                        onPressed: () {
                          controller.paymentStarting();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            3,
                            81,
                            145,
                          ),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          "Pay Now",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
