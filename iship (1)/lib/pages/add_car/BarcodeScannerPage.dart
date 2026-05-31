import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../widgets/appbar/simple_appbar.dart';
import 'controller.dart';

class BarcodeScannercPage extends StatelessWidget {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  final AddCarPageController addCarPageController = Get.find();

  String? scannedVin;
  final MobileScannerController scannerController = MobileScannerController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CupertinoPageScaffold(
        navigationBar: SimpleAppBar(title: 'Scan Barcode'.obs),
        /*trailing: GestureDetector(
          onTap: () => createInventoryPageController.scannerController.switchCamera(),
          child: Icon(CupertinoIcons.camera_rotate),
        ),*/

        child: MobileScanner(
          controller: scannerController,

          //allowDuplicates: false,
          onDetect: (BarcodeCapture capture) {
            final barcodes = capture.barcodes;
            for (final barcode in barcodes) {
              if (barcode.rawValue != null) {
                addCarPageController.handleScannedBarcode(barcode.rawValue!);

                break; // Exit loop after first successful scan
              }
            }
          },
        ),
      ),
    );
  }

  @override
  void onClose() {
    scannerController.dispose();
    //super.onClose();
  }
}
