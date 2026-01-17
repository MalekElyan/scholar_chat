import 'package:flutter/material.dart';
import 'package:scholar_chat/models/message.dart';

import '../constants.dart';
class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,required this.message
  });

  final Message message;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.only(left: 16,top: 12,bottom: 12,right: 16),
        margin: EdgeInsets.only(left: 12,top: 8,bottom: 8,right: 30),
        decoration:BoxDecoration(
          borderRadius: BorderRadius.only(topLeft:Radius.circular(32),topRight:Radius.circular(32),
            bottomRight:Radius.circular(32),  ),
          color: kPrimaryColor,
        ) ,
        child:Text(message.message,style: TextStyle(
          color: Colors.white,
      
        ),) ,
      ),
    );
  }
}
class ChatBubbleTow extends StatelessWidget {
  const ChatBubbleTow({
    super.key,required this.message
  });

  final Message message;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: EdgeInsets.only(left: 16,top: 12,bottom: 12,right: 16),
        margin: EdgeInsets.only(left: 30,top: 8,bottom: 8,right: 12),
        decoration:BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft:Radius.circular(32),
            topRight:Radius.circular(32),
            bottomLeft:Radius.circular(32),  ),
          color: Colors.cyan,
        ) ,
        child:Text(message.message,style: TextStyle(
          color: Colors.white,

        ),) ,
      ),
    );
  }
}