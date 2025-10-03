
import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  final IconData iconLeading;
  final IconData iconTrealing;
   final String? text;
  const CustomListTile({super.key,  this.text, required this.iconLeading, required this.iconTrealing});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(text!,style:const TextStyle(fontSize: 15,fontWeight: FontWeight.w500),),
      leading: Icon(iconLeading),
      trailing:Icon(iconTrealing) ,
    );
  }
}