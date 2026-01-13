import 'package:flutter/material.dart';
import 'package:paymentintg/controller/payment_controller.dart';
import 'package:get/get.dart';

class PaymentStatusScreen extends GetView<PaymentController> {
  const PaymentStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Payment Status",
          style: TextStyle(color: Colors.black, fontSize: 20),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Center(
        child: Obx(() {
          if (controller.loadingStatus.value) {
            return const CircularProgressIndicator();
          } else {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: controller.sucessStatus.value
                          ? Colors.green
                          : Colors.red,
                      shape: BoxShape.circle,
                      boxShadow: const [
                        BoxShadow(color: Colors.black26, blurRadius: 10),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        controller.sucessStatus.value
                            ? Icons.check
                            : Icons.close,
                        color: Colors.white,
                        size: 60,
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  Text(
                    controller.message.value,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 28,
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    height: 70,
                    width: 260,
                    child: Center(
                      child: Text(
                        controller.submessage.value,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  controller.sucessStatus.value
                      ? Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: const [
                              BoxShadow(color: Colors.black12, blurRadius: 8),
                            ],
                          ),
                          child: Column(
                            children: [
                              _DetailRow(
                                title: "Transaction ID",
                                value: "TXN982173",
                              ),
                              const Divider(height: 22),
                              _DetailRow(title: "Amount", value: "₹10.00"),
                              const Divider(height: 22),
                              _DetailRow(title: "Payment Method", value: "UPI"),
                              const Divider(height: 22),
                              _DetailRow(title: "Status", value: "Completed"),
                              const Divider(height: 22),
                              _DetailRow(
                                title: "Reference No",
                                value: "REF209871",
                              ),
                              const Divider(height: 22),
                              _DetailRow(title: "Date", value: "12 Jan 2026"),
                              const Divider(height: 22),
                              _DetailRow(title: "Time", value: "04:32 PM"),
                            ],
                          ),
                        )
                      : Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: const [
                              BoxShadow(color: Colors.black12, blurRadius: 8),
                            ],
                          ),
                          child: Column(
                            children: const [
                              Icon(
                                Icons.info_outline,
                                size: 40,
                                color: Colors.orange,
                              ),
                              SizedBox(height: 12),
                              Text(
                                "Why did this happen?",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "• Network issue\n"
                                "• Insufficient balance\n"
                                "• Bank server down\n"
                                "• Incorrect payment details\n\n"
                                "Please try again or use another payment method.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black54,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),

                  const SizedBox(height: 35),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        if (controller.sucessStatus.value) {
                          Get.back();
                        } else {
                          controller.paymentStarting();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: controller.sucessStatus.value
                          ? const Text(
                              "Go Back",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(Icons.repeat),
                                SizedBox(width: 6),
                                Text(
                                  "Try Again",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),

                  if (!controller.sucessStatus.value)
                    const SizedBox(height: 15),

                  if (!controller.sucessStatus.value)
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.back();
                        },
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.black,
                          backgroundColor: const Color.fromARGB(
                            35,
                            158,
                            158,
                            158,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          "Cancel and Return Home",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          }
        }),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String title;
  final String value;

  const _DetailRow({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(color: Colors.black54, fontSize: 14),
        ),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ],
    );
  }
}
