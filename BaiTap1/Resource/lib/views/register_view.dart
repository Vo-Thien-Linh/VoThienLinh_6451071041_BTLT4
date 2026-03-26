import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../widgets/custom_text_field.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isChecked = false;

  bool get isValid {
    return _formKey.currentState?.validate() == true && isChecked;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng ký - 6451071041'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          onChanged: () {
            setState(() {});
          },
          child: Column(
            children: [
              const Icon(Icons.account_circle, size: 80, color: Color(0xFF1A3939)),
              const Text("Account Circle", style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 30),
              CustomTextField(
                label: 'Họ và tên',
                controller: nameController,
                validator: Validators.validateName,
              ),
              const SizedBox(height: 12),

              CustomTextField(
                label: 'Email',
                controller: emailController,
                validator: Validators.validateEmail,
              ),
              const SizedBox(height: 12),

              CustomTextField(
                label: 'Mật khẩu',
                controller: passwordController,
                validator: Validators.validatePassword,
                obscureText: true,
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (value) {
                      setState(() {
                        isChecked = value!;
                      });
                    },
                  ),
                  const Expanded(
                    child: Text(
                        'Tôi đồng ý với điều khoản - 6451071041'),
                  )
                ],
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: isValid
                    ? () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Đăng ký thành công - Linh'),
                      ),
                    );
                  }
                }
                    : null,
                child: const Text('Đăng ký'),
              )
            ],
          ),
        ),
      ),
    );
  }
}