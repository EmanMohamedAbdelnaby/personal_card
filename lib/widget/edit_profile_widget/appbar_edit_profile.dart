import 'package:flutter/material.dart';

class AppBarEditProfile extends StatelessWidget {
  const AppBarEditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
         Positioned(
          left: 0,
          right: 0,         
           child: Container(
            height: 180,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                   Color(0xff711D1D),
                    Color.fromARGB(217, 237, 237, 234),
                     
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
            ) )),
         ),
        Positioned(
          top: -20.93,
          left: 246.84,
          height: 216.33,
          width: 150.2,
          child: Image.asset("assets/images/Ellipse 7.png"),),
          Positioned(
          top: 61,
          left: 34,
          height: 38,
          width: 20,
          child: IconButton(
            icon: Icon(Icons.arrow_back_ios_new,color: Colors.white.withOpacity(0.7),size: 24,),
            onPressed: (){},)),
      ],
    );
  }
}

