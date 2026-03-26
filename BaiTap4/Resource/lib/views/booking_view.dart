import 'package:flutter/material.dart';
import '../widgets/date_picker.dart';
import '../widgets/time_picker.dart';
import '../widgets/service_dropdown.dart';
import '../utils/validators.dart';

class BookingView extends StatefulWidget {
  @override
  _BookingViewState createState() => _BookingViewState();
}

class _BookingViewState extends State<BookingView> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String service = "Kiem tra tong quat";

  String? errorDate;

  void submit() {
    setState(() {
      errorDate = Validator.validateDate(selectedDate);
    });

    if (errorDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Dat lich thanh cong - Linh")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dat lich - 6451071041")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [
            DatePickerField(
              date: selectedDate,
              onPick: (d) => setState(() => selectedDate = d),
              error: errorDate,
            ),

            SizedBox(height: 10),

            TimePickerField(
              time: selectedTime,
              onPick: (t) => setState(() => selectedTime = t),
            ),

            SizedBox(height: 10),

            ServiceDropdown(
              value: service,
              onChanged: (val) {
                setState(() => service = val!);
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: submit,
              child: Text("Xac nhan dat lich"),
            )
          ],
        ),
      ),
    );
  }
}