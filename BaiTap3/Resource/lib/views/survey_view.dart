import 'package:flutter/material.dart' hide RadioGroup;
import '../widgets/checkbox_group.dart';
import '../widgets/radio_group.dart';
import '../widgets/note_input.dart';
import '../utils/validators.dart';

class SurveyView extends StatefulWidget {
  const SurveyView();

  @override
  _SurveyViewState createState() => _SurveyViewState();
}

class _SurveyViewState extends State<SurveyView> {
  List<String> selected = [];
  String satisfaction = "Hai long";
  String? error;
  final noteController = TextEditingController();

  void handleCheckbox(String item, bool checked) {
    setState(() {
      if (checked) {
        selected.add(item);
      } else {
        selected.remove(item);
      }
    });
  }

  void submit() {
    setState(() {
      error = Validator.validateCheckbox(selected);
    });

    if (error == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Gui thanh cong - Linh")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Survey - 6451071041")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [
            Text("So thich"),

            CheckboxGroup(
              selected: selected,
              onChanged: handleCheckbox,
              errorText: error,
            ),

            SizedBox(height: 10),

            Text("Muc do hai long"),

            RadioGroup(
              value: satisfaction,
              onChanged: (val) {
                setState(() => satisfaction = val!);
              },
            ),

            SizedBox(height: 10),

            NoteInput(controller: noteController),

            SizedBox(height: 20),

            ElevatedButton(onPressed: submit, child: Text("Gui khao sat")),
          ],
        ),
      ),
    );
  }
}
