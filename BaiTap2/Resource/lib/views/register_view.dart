import 'package:flutter/material.dart';
import '../widgets/text_input.dart';
import '../widgets/gender_dropdown.dart';
import '../widgets/marital_radio.dart';
import '../widgets/income_slider.dart';
import '../utils/validators.dart';

class FormView extends StatefulWidget {
  @override
  _FormViewState createState() => _FormViewState();
}

class _FormViewState extends State<FormView> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController(text: "Linh");
  final ageController = TextEditingController();

  String gender = "Nam";
  String marital = "Doc than";
  double income = 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Form thong tin ca nhan")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextInput(
                label: "Ho va ten",
                controller: nameController,
              ),
              SizedBox(height: 10),

              TextInput(
                label: "Tuoi",
                controller: ageController,
                validator: Validator.validateAge,
              ),
              SizedBox(height: 10),

              GenderDropdown(
                value: gender,
                onChanged: (val) {
                  setState(() => gender = val!);
                },
              ),
              SizedBox(height: 10),

              Text("Tinh trang hon nhan"),
              MaritalRadio(
                value: marital,
                onChanged: (val) {
                  setState(() => marital = val!);
                },
              ),

              IncomeSlider(
                value: income,
                onChanged: (val) {
                  setState(() => income = val);
                },
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Hop le!")),
                    );
                  }
                },
                child: Text("Submit"),
              )
            ],
          ),
        ),
      ),
    );
  }
}