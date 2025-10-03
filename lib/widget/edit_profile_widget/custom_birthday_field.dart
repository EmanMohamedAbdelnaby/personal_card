import 'package:date_field/date_field.dart';
import 'package:flutter/material.dart';

class BirthdayField extends StatefulWidget {
  const BirthdayField({super.key});

  @override
  State<BirthdayField> createState() => _BirthdayFieldState();
}

class _BirthdayFieldState extends State<BirthdayField> {
  DateTime? selectedDate;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
       width: 261,
      height: 36,
      child: DateTimeFormField(
        decoration:  InputDecoration(
          contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          hintText: "Birthday",
          border:OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.black, width: 1),
              ),
              enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.black, width: 1),
            ),
          suffixIcon:const Icon(Icons.arrow_drop_down,color: Colors.black,),
        ),
        mode: DateTimeFieldPickerMode.date,
        autovalidateMode: AutovalidateMode.always,
        validator: (e) => (e?.day ?? 0) == 1 ? 'Please select a date' : null,
        onDateSelected: (DateTime value) {
          setState(() {
            selectedDate = value;
          });
        },
      ),
    );
  }
}
