import 'package:exam/core/constant/constant.dart';
import 'package:exam/widget/profile_details_widget/custom_list_tile.dart';
import 'package:exam/widget/profile_details_widget/tob_profile_page.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios,color: Colors.black,),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.01,
        title: const Text("My Profile",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              color: Colors.black,
            )),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Icon(
              Icons.settings,
              color: Colors.black,
              size: 27,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const TopProfilePage(
              name: "Sabrina Aryan",
              image: "assets/images/Ellipse 3.png",
              email: "SabrinaAry208@gmailcom",
            ),
            Expanded(
              child: Column(
                children: [
                  const SizedBox(
                    height: 25,
                  ),
                  Expanded(
                    child: ListView.separated(
                        itemCount: listItems.length,
                        itemBuilder: (BuildContext context, int index) {
                          return CustomListTile(
                            iconLeading: listItems[index].iconLeading,
                            iconTrealing: listItems[index].iconTrailing,
                            text: listItems[index].text,
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) {
                          // bool isShowDivider=index==3 || index =5 || index=7;
                          if (index == 1 || index == 5 || index == 8) {
                            return const Divider(
                              height: 2,
                              color: Colors.black,
                              thickness: 1,
                              endIndent: 20,
                              indent: 20,
                            );
                          } else {
                            return const SizedBox();
                          }
                        }),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
