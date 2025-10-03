

import 'package:flutter/material.dart';

class TopProfilePage extends StatelessWidget {
  final String?image;
  final String? name;
  final String? email;
  const TopProfilePage({super.key, this.name, this.email, this.image});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(name!,style:const TextStyle(fontSize: 25,fontWeight: FontWeight.w500),),
      leading:CircleAvatar(radius: 40,child: Image.asset(image!,width: 86,height: 86,fit: BoxFit.fill),) ,
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(email!,style:const TextStyle(fontSize: 15,fontWeight: FontWeight.w500)),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue,),
            onPressed: (){}, child:const Text("Edite Profile"))
        ],
      ),
    );
  }
}
