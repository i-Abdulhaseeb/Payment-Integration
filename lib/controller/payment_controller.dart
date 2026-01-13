import 'dart:io';

import 'package:get/get.dart';
import 'package:paymentintg/screens/payment_status_screen.dart';
import 'package:weipl_checkout_flutter/weipl_checkout_flutter.dart';

class PaymentController extends GetxController {
  late WeiplCheckoutFlutter instance1;
  String deviceId = '';
  RxBool sucessStatus = false.obs;
  RxBool loadingStatus = true.obs;
  RxString message = ''.obs;
  RxString submessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    instance1 = WeiplCheckoutFlutter();
    instance1.on(WeiplCheckoutFlutter.wlResponse, onSuccess, onError);
    if (Platform.isAndroid) {
      deviceId = "AndroidSH2";
    } else if (Platform.isIOS) {
      deviceId = "iOSSH2";
    }
  }

  void paymentStarting() {
    loadingStatus.value = true;
    message.value = '';
    submessage.value = '';

    Get.to(() => PaymentStatusScreen());
    var reqJson = {
      "features": {
        "enableAbortResponse": true,
        "enableExpressPay": true,
        "enableInstrumentDeRegistration": true,
        "enableMerTxnDetails": true,
      },
      "consumerData": {
        "deviceId": deviceId,
        "token":
            "a7356fb644fa98999a45d62361c80a574ff24f96b59669381593edbb97ef4feb0ea427d19e79b8d4ef5d82d38bb0eae890615b5054c702695deef11ec771b751",
        "paymentMode": "all",
        "merchantLogoUrl":
            "https://www.paynimo.com/CompanyDocs/company-logo-vertical.png", //provided merchant logo will be displayed
        "merchantId": "L3348",
        "currency": "INR",
        "consumerId": "c964634",
        "consumerMobileNo": "9876543210",
        "consumerEmailId": "test@test.com",
        "txnId": DateTime.now().millisecondsSinceEpoch
            .toString(), //Unique merchant transaction ID
        "items": [
          {"itemId": "first", "amount": "10", "comAmt": "0"},
        ],
        "customStyle": {
          "PRIMARY_COLOR_CODE": "#45beaa", //merchant primary color code
          "SECONDARY_COLOR_CODE":
              "#FFFFFF", //provide merchant's suitable color code
          "BUTTON_COLOR_CODE_1":
              "#2d8c8c", //merchant"s button background color code
          "BUTTON_COLOR_CODE_2":
              "#FFFFFF", //provide merchant's suitable color code for button text
        },
      },
    };
    instance1.open(reqJson);
  }

  void onSuccess(dynamic response) {
    loadingStatus.value = false;
    sucessStatus.value = true;
    message.value = "Payment Successfull";
    submessage.value =
        'Your transaction has been completed successfully.A recepit has been sent to your email';
    Get.snackbar("Payment Successfull", "Your payment was  Successfull");
  }

  void onError(dynamic response) {
    loadingStatus.value = false;
    sucessStatus.value = false;
    message.value = "Payment Failed";
    submessage.value =
        'Something went wrong with your transaction. Please check your payment details and try again.';
    print(response); //will help me understand what the error was
    Get.snackbar("Payment failed", "Your payment was not Successfull");
  }
}
