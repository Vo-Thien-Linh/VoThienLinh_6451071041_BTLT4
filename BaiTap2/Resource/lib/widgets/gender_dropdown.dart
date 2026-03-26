import 'package:flutter/material.dart';

class GenderDropdown extends StatelessWidget {
  final String value;
  final Function(String?) onChanged;

  GenderDropdown({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      items: ["Nam", "Nu"]
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: "Gioi tinh",
        border: OutlineInputBorder(),
      ),
    );
  }
}