import 'package:exam/Screen/profile_screen.dart';
import 'package:exam/widget/edit_profile_widget/appbar_edit_profile.dart';
import 'package:exam/widget/edit_profile_widget/custom_birthday_field.dart';
import 'package:exam/widget/edit_profile_widget/custom_gender_bottom_sheet.dart';
import 'package:exam/widget/edit_profile_widget/custom_text_field.dart';
import 'package:exam/widget/edit_profile_widget/primary_button_widget.dart';
import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController usernameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController birthController;
  late TextEditingController genderController;

  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    usernameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    birthController = TextEditingController();
    genderController = TextEditingController();
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          const AppBarEditProfile(),
          Positioned(
            top: 150,
            left: 0,
            right: 0,
            child: SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Center(
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 60),
                        const Text(
                          "Edit Profile",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 25),
                        const Text(
                          "First Name",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextFormeFieldStyle(
                          controller: firstNameController,
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          "Last Name",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextFormeFieldStyle(
                          controller: lastNameController,
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          "Username",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextFormeFieldStyle(
                          controller: usernameController,
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          "Email",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextFormeFieldStyle(
                          controller: emailController,
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          "Phone Number",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextFormeFieldStyle(
                          hintText: "+234",
                          prefixIcon:IconButton(
                            onPressed: (){}, 
                            icon: const Icon(
                            Icons.arrow_drop_down,
                            color: Colors.black,
                          ),) ,
                          controller: phoneController,
                        ),
                        const SizedBox(height: 14),
                        const BirthdayField(),
                        const SizedBox(height: 14),
                        TextFormeFieldStyle(
                          controller: genderController,
                          hintText: "Gender",
                          suffixIcon: IconButton(
                            onPressed: (){
                          showModalBottomSheet(
                         context: context,
                         shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                         ),
                         builder: (context) => GenderBottomSheet(
                           onSelected: (value) {
                          setState(() {
                            genderController.text = value;
                          });
                        },
                      ),
                    );
                            }, 
                            icon: const Icon(
                            Icons.arrow_drop_down,
                            color: Colors.black,
                          ),),
                        ),
                        const SizedBox(height: 20),
                        PrimaryButtonWidget(
                          borderRaduis: 20,
                          buttonWidth: 261,
                          buttonHight: 36,
                          textColor: Colors.white,
                          buttonColor: const Color(0xff124A7D),
                          bootonText: 'Edit Profile',
                          fontsize: 12,
                          onpressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ProfileScreen(),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const Positioned(
            top: 100,
            left: 145,
            child: CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("assets/images/Ellipse 3.png"),
            ),
          ),
        ],
      ),
    );
  }
}
