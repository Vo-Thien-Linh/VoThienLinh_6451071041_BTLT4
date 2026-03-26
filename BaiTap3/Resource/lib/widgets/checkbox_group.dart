import 'package:flutter/material.dart';

class CheckboxGroup extends StatelessWidget {
  final List<String> selected;
  final Function(String, bool) onChanged;
  final String? errorText;

  const CheckboxGroup({
    required this.selected,
    required this.onChanged,
    this.errorText,
  });

  static const List<String> items = ["Phim anh", "The thao", "Am nhac", "Du lich"];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...items.map(
          (e) => CheckboxListTile(
            title: Text(e),
            value: selected.contains(e),
            onChanged: (val) {
              onChanged(e, val!);
            },
          ),
        ),
        if (errorText != null)
          Text(errorText!, style: TextStyle(color: Colors.red)),
      ],
    );
  }
}
