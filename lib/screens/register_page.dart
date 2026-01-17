import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:scholar_chat/screens/chat_page.dart';

import '../constants.dart';
import '../helper/show-snack-bar.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
class RegisterPage extends StatefulWidget {
  RegisterPage({super.key});
  String id = 'registerPage';
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  String? email;
  String? password;
  bool isLoading=false;

GlobalKey<FormState>formKey=GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Form(
            key: formKey,
            child: ListView(
              children: [
                const SizedBox(
                  height: 75,
                ),
                Image.asset(
                kLogo,
                  height: 100,
                ),
                const SizedBox(
                  height: 10,
                ), //Image
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Scholar Chat',
                      style: TextStyle(
                        fontSize: 32,
                        color: Colors.white,
                        fontFamily: 'pacifico',
                      ),
                    ),
                  ],
                ), //Scholar Chat
                const SizedBox(
                  height: 30,
                ),
                const Row(
                  children: [
                    Text(
                      'Register',
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ), //Register
                const SizedBox(
                  height: 20,
                ),
                CustomFormTextField.CustomFormTextField(
                    hidden: false,
                    onChange: (data) {
                      email = data;
                    },
                    text: 'Email'), //Email
                const SizedBox(
                  height: 10,
                ),
                CustomFormTextField.CustomFormTextField(
                  hidden: true,
                    onChange: (data) {
                      password = data;
                    },
                    text: 'PassWord'), //Password
                const SizedBox(
                  height: 25,
                ),
                CustomButton(
                  onTap: () async {
                   if (formKey.currentState!.validate()) {
                     isLoading=true;
                     setState(() {});
                     try { await registerUser();
                    Navigator.pushNamed(context, ChatPage.id);
                     }
                     on FirebaseAuthException catch (e) {
                       if (e.code == 'weak-password') {
                         showSnackBar(context,'weak-password');
                       } else if (e.code == 'email-already-in-use') {
                         showSnackBar(context,'email already in use');
                       }}
                     catch(e){
                       print(e);
                       showSnackBar(context,'there was an ;erorr try agian');
                     }
                     isLoading=false;
                   setState(() {});
                   }

                   else
                     {

                     }
                 //    print(user.user!.displayName);
                  },
                  title: "Register",
                ), //LoginButton
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account ?",
                      style: TextStyle(color: Colors.white),
                    ),
                    GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          "  Login",
                          style: TextStyle(color: Color(0x7DD7E3FF)),
                        ))
                  ], //dont have an account ?
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Future<void> registerUser() async {
    var auth = FirebaseAuth.instance;
                  UserCredential user = await auth.createUserWithEmailAndPassword(
                      email: email!, password: password!
                  );

  }
}
