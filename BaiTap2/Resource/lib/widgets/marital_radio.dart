import 'package:flutter/material.dart';

class MaritalRadio extends StatelessWidget {
  final String value;
  final Function(String?) onChanged;

  MaritalRadio({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RadioListTile(
          title: Text("Doc than"),
          value: "Doc than",
          groupValue: value,
          onChanged: onChanged,
        ),
        RadioListTile(
          title: Text("Ket hon"),
          value: "Ket hon",
          groupValue: value,
          onChanged: onChanged,
        ),
        RadioListTile(
          title: Text("Ly hon"),
          value: "Ly hon",
          groupValue: value,
          onChanged: onChanged,
        ),
      ],
    );
  }
}