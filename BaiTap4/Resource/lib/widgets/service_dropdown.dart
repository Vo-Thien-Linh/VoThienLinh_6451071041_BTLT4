import 'package:flutter/material.dart';

class ServiceDropdown extends StatelessWidget {
  final String value;
  final Function(String?) onChanged;

  ServiceDropdown({required this.value, required this.onChanged});

  final List<String> services = [
    "Kiem tra tong quat",
    "Dich vu 2",
    "Dich vu 3"
  ];

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      items: services
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: "Chon dich vu",
        border: OutlineInputBorder(),
      ),
    );
  }
}