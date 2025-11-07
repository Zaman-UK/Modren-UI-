import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:record_digitzation_second/utils/colors/colors.dart';

import '../../widgets/elevated_button_widget.dart';
import '../../widgets/text_field_widget.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formkey = GlobalKey<FormState>();
  bool isHidden = false;

  void toggelPasswordView() {
    isHidden = !isHidden;
    setState(() {});
  }

  String? email;
  String? password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        shadowColor: Colors.white12,
        elevation: 2,
        centerTitle: true,
        title: const Text(
          'Home',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700),
        ),
        backgroundColor: UtilsColors.orange,
      ),
      body: Container(
        color: UtilsColors.orange, // Orange top area
        child: Form(
          key: formkey,
          child: Column(
            children: [
              // Top portion (orange + logo)
              Expanded(
                flex: 1,
                child: Container(
                  color: UtilsColors.orange,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Image.asset(
                        'assets/images/logo.png',
                        scale: 8,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),

              Expanded(
                flex: 3,
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50),
                      topRight: Radius.circular(50),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(
                        top: MediaQuery.of(context).size.height * 0.06,
                        left: 20,
                        right: 20),
                    child: Column(
                      children: [
                        TextFieldWidget(
                          labelText: 'Email',
                          keyboardType: TextInputType.text,
                          obscureText: false,
                          suffixIcon: Icon(
                            Icons.email_outlined,
                            color: UtilsColors.orange,
                          ),
                          maxLength: 13,
                          readOnly: false,
                          value: email,
                          onChanged: (String? value) {
                            email = value;
                          },
                          validate: (String? value) {
                            if (value != email || value!.isEmpty) {
                              return ('Please enter email');
                            } else {
                              return null;
                            }
                          },
                        ),
                        TextFieldWidget(
                          keyboardType: TextInputType.text,
                          labelText: 'Password',
                          obscureText: isHidden,
                          maxLength: 13,
                          readOnly: false,
                          suffixIcon: InkWell(
                            onTap: toggelPasswordView,
                            child: Icon(
                              isHidden
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: UtilsColors.orange,
                            ),
                          ),
                          value: password,
                          onChanged: (String? value) {
                            password = value;
                          },
                          validate: (String? value) {
                            if (value != password || value!.length != 13) {
                              return 'please enter a valid password';
                            } else {
                              return null;
                            }
                          },
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButtonWidget(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const HomeScreen()));
                                },
                                text: 'Login',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
