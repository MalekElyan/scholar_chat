import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:scholar_chat/screens/chat_page.dart';
import 'package:scholar_chat/screens/register_page.dart';
import 'package:scholar_chat/widgets/custom_button.dart';
import 'package:scholar_chat/widgets/custom_text_field.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import '../constants.dart';
import '../helper/show-snack-bar.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
static String id='LoginPage';
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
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
                const SizedBox(height: 75,),
                Image.asset(kLogo,height: 100,),           //Image
                const SizedBox(height: 10,),
                const Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     Text('Scholar Chat',style: TextStyle(
                      fontSize: 32,
                      color: Colors.white ,
                      fontFamily: 'pacifico',
                                 ),),
                   ],
                 ),  //Scholar Chat
                const SizedBox(height: 30,),
                const Row(
                  children: [
                    Text('Login',style: TextStyle(
                      fontSize: 24,
                      color: Colors.white ,
                    ),),
                  ],
                ),                                     //Login
                const SizedBox(height: 20,),
                 CustomFormTextField.CustomFormTextField(
                   hidden: false,
                   text: 'Email',
                   onChange: (data) {
                   email = data;
                 },),               //Email
                const SizedBox(height: 10,),
                 CustomFormTextField.CustomFormTextField(
                   hidden: true,
                   text: 'PassWord',
                   onChange: (data) {
                     password = data;
                   },),            //Password
                const SizedBox(height: 25,),
                 CustomButton(title: 'Login',
                   onTap: () async {

                     if (formKey.currentState!.validate()) {
                       isLoading=true;
                       setState(() {});
                       try { await loginUser();
                       Navigator.pushNamed(context,ChatPage.id,arguments: email );

                       }
                       on FirebaseAuthException catch (e) {
                         if (e.code == 'user-not-found') {
                           showSnackBar(context,'user not found');
                         } else if (e.code == 'wrong-password') {
                           showSnackBar(context,'wrong password');
                         }}
                       catch(e){
                         print(e);
                         showSnackBar(context,'There was an error, please try again.');

                       }
                       isLoading=false;
                       setState(() {});
                     }

                     else
                     {
                       showSnackBar(context, 'Please fill all fields correctly.');
                     }

                   },
                 ),                                //LoginButton
                const SizedBox(height: 10,),
                 Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("dont have an account ?",style: TextStyle(color: Colors.white),),
                    GestureDetector(
                        onTap:(){Navigator.pushNamed(context, RegisterPage().id);},
                        child: Text("  Register",style: TextStyle(color: Color(0x7DD7E3FF)),),),
                  ],                                  //dont have an account ?
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }


  Future<void> loginUser() async {
    var auth = FirebaseAuth.instance;
    UserCredential user = await auth.signInWithEmailAndPassword(
        email: email!, password: password!
    );

  }
}
