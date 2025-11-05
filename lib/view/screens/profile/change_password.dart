import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/view/screens/auth/login/login.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/ios_bottom_padding.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:flutter/material.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  GlobalKey<FormState> formKey3 = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: "Change Password"),
      body: Padding(
        padding: AppSizes.DEFAULT,

        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PasswordTextField(
                lebel: 'Old password',
                hint: 'Old password',
                isObSecure: true,
                onTap: () {},
              ),
              PasswordTextField(
                lebel: 'Create new password',
                hint: 'Create new password',
                isObSecure: true,
                onTap: () {},
              ),
              PasswordTextField(
                lebel: 'Confirm new password',
                hint: 'Confirm new password',
                isObSecure: true,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: AppSizes.DEFAULT,

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyButton(onTap: () {}, buttonText: "Save changes"),

            IOSBottomPadding(),
          ],
        ),
      ),
    );
  }
}
