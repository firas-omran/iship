import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../widgets/appbar/simple_appbar.dart';
import 'controller.dart';

class BarcodeScannerPage extends StatelessWidget {
  var previousRoute = Get.arguments;
  late final CreateInventoryPageController createInventoryPageController =
      Get.find();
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
                createInventoryPageController
                    .handleScannedBarcode(barcode.rawValue!);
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
