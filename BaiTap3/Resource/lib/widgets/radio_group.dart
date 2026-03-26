import 'package:flutter/material.dart';

class RadioGroup extends StatelessWidget {
  final String value;
  final Function(String?) onChanged;

  const RadioGroup({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RadioListTile(
          title: Text("Hai long"),
          value: "Hai long",
          groupValue: value,
          onChanged: onChanged,
        ),
        RadioListTile(
          title: Text("Binh thuong"),
          value: "Binh thuong",
          groupValue: value,
          onChanged: onChanged,
        ),
        RadioListTile(
          title: Text("Chua hai long"),
          value: "Chua hai long",
          groupValue: value,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
