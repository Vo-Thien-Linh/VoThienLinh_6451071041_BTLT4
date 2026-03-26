import 'package:flutter/material.dart';

class IncomeSlider extends StatelessWidget {
  final double value;
  final Function(double) onChanged;

  IncomeSlider({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Muc thu nhap: ${value.toInt()} tr VND"),
        Slider(
          value: value,
          min: 0,
          max: 30,
          divisions: 30,
          onChanged: onChanged,
        ),
      ],
    );
  }
}