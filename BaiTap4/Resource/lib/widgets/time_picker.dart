import 'package:flutter/material.dart';

class TimePickerField extends StatelessWidget {
  final TimeOfDay? time;
  final Function(TimeOfDay) onPick;

  TimePickerField({required this.time, required this.onPick});

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: true,
      decoration: InputDecoration(
        labelText: "Chon gio",
        hintText: time == null ? "Chon gio" : time!.format(context),
        border: OutlineInputBorder(),
      ),
      onTap: () async {
        TimeOfDay? picked = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.now(),
        );
        if (picked != null) onPick(picked);
      },
    );
  }
}