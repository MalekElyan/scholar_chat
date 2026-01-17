import 'package:flutter/material.dart';

class CustomFormTextField extends StatelessWidget {
   CustomFormTextField.CustomFormTextField({super.key, required this.text,this.onChange, required this.hidden});
final String text;
final bool hidden;
Function(String)?onChange;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: hidden ,
      validator: (data){
        if(data!.isEmpty){return 'field is required'; }
      },
      onChanged: onChange,
      decoration: InputDecoration(
        hintText: text,
        hintStyle: const TextStyle(color: Colors.white,),
        enabledBorder: const OutlineInputBorder(borderSide:BorderSide(color: Colors.white,),),
        focusedBorder: const OutlineInputBorder(borderSide:BorderSide(color: Colors.blue,),),
        border: const OutlineInputBorder(borderSide:BorderSide(color: Colors.white,),),
      ),
    );
  }
}
