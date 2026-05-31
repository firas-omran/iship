import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/auth/Login_resp.dart';

class ForgetPasswordPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  RxBool loading = false.obs;
  LoginResp? loginResponse;

  ///TODO: Remove on production
  TextEditingController mobileController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
  }

  void changeLoading() {
    loading.value = !loading.value;
  }
}
