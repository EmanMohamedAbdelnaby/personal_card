import 'package:flutter/material.dart';

class GenderBottomSheet extends StatelessWidget {
  final Function(String) onSelected;

  const GenderBottomSheet({super.key, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Select Gender',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ListTile(
            title: const Text('Male'),
            onTap: () {
              onSelected('Male');
              Navigator.pop(context);
            },
          ),
          ListTile(
            title: const Text('Female'),
            onTap: () {
              onSelected('Female');
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}

