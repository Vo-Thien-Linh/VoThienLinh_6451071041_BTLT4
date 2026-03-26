import 'package:flutter/material.dart';

class DatePickerField extends StatelessWidget {
  final DateTime? date;
  final Function(DateTime) onPick;
  final String? error;

  DatePickerField({
    required this.date,
    required this.onPick,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          readOnly: true,
          decoration: InputDecoration(
            labelText: "Chon ngay",
            hintText: date == null ? "Select Date" : date.toString().split(" ")[0],
            border: OutlineInputBorder(),
          ),
          onTap: () async {
            DateTime now = DateTime.now();
            DateTime? picked = await showDatePicker(
              context: context,
              initialDate: now,
              firstDate: DateTime(2000),
              lastDate: DateTime(2100),
            );
            if (picked != null) onPick(picked);
          },
        ),
        if (error != null)
          Text(error!, style: TextStyle(color: Colors.red)),
      ],
    );
  }
}