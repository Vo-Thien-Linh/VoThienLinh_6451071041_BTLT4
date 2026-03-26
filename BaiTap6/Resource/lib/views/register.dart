import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../widgets/Custom_textfield.dart';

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
  final confirmController = TextEditingController();

  bool showPass = false;
  bool showConfirm = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Đăng ký - 6451071041')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              CustomTextField(
                label: 'Họ tên',
                controller: nameController,
                validator: (v) => v!.isEmpty ? 'Nhập họ tên' : null,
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
                obscure: !showPass,
                validator: Validators.validatePassword,
                onChanged: (_) => setState(() {}),
                suffix: IconButton(
                  icon: Icon(
                    showPass ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      showPass = !showPass;
                    });
                  },
                ),
              ),
              const SizedBox(height: 12),

              CustomTextField(
                label: 'Xác nhận mật khẩu',
                controller: confirmController,
                obscure: !showConfirm,
                validator: (v) =>
                    Validators.confirmPassword(passwordController.text, v),
                onChanged: (_) => setState(() {}),
                suffix: IconButton(
                  icon: Icon(
                    showConfirm ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      showConfirm = !showConfirm;
                    });
                  },
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Đăng ký thành công'),
                      ),
                    );
                  }
                },
                child: const Text('Đăng ký'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
