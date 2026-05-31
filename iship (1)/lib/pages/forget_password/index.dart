import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../res/app_colors.dart';
import '../../widgets/appbar/simple_appbar.dart';

class ForgetPasswordPage extends StatefulWidget {
  @override
  _ForgetPasswordPageState createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  bool _isCurrentPasswordVisible = false;
  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CupertinoPageScaffold(
        navigationBar: SimpleAppBar(title: 'Forget Password'.obs),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8.h),
              _buildPasswordField('Current Password', _isCurrentPasswordVisible,
                  () {
                setState(() {
                  _isCurrentPasswordVisible = !_isCurrentPasswordVisible;
                });
              }),
              SizedBox(height: 30.h),
              _buildPasswordField('New Password', _isNewPasswordVisible, () {
                setState(() {
                  _isNewPasswordVisible = !_isNewPasswordVisible;
                });
              }),
              SizedBox(height: 30.h),
              _buildPasswordField(
                  'Confirm New Password', _isConfirmPasswordVisible, () {
                setState(() {
                  _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                });
              }),
              SizedBox(height: 30.h),
              Text(
                'Passwords must be a minimum of 8 characters with at least one number and one letter.',
                style: TextStyle(color: AppColors.greyColor),
              ),
              SizedBox(height: 50.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CupertinoButton(
                    color: AppColors.primaryColor,
                    onPressed: () {
                      // Handle save action
                    },
                    child: Text('Save',
                        style: TextStyle(color: CupertinoColors.white)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField(
      String placeholder, bool isVisible, Function toggleVisibility) {
    return Stack(
      alignment: Alignment.centerRight,
      children: [
        CupertinoTextField(
          placeholder: placeholder,
          obscureText: !isVisible,
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16.0),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        GestureDetector(
          onTap: () => toggleVisibility(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Icon(
              isVisible ? CupertinoIcons.eye : CupertinoIcons.eye_slash,
              color: AppColors.greyColor,
            ),
          ),
        ),
      ],
    );
  }
}
