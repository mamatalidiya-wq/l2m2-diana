import 'package:flutter/material.dart';
import 'package:l2m2/widgets/app_input.dart';
import 'package:l2m2/theme/app_colors.dart';
import 'package:l2m2/data/auth.dart';
import 'package:l2m2/screens/register/register_screen.dart';

class LoginScreen extends  StatefulWidget{
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState () => _LoginScreenState ();
}
  class _LoginScreenState extends State<LoginScreen>{
    final _formKey = GlobalKey<FormState>();
    final _emailController = TextEditingController();
    final _passwordController = TextEditingController();
  
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose(); 
  }
  void _submit() {
  if (!_formKey.currentState!.validate()) return;

  if (Auth.login(
    _emailController.text.trim(),
    _passwordController.text,
  )) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Вход выполнен успешно')),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Неверный email или пароль')),
    );
  }
}
@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('Вход'),
    ),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            AppInput(
              label: 'Email',
              icon: Icons.email,
              controller: _emailController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Введите email';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            AppInput(
              label: 'Пароль',
              icon: Icons.lock,
              controller: _passwordController,
              isPassword: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Введите пароль';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.mint,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 32,
                ),
              ),
              onPressed: _submit,
              child: const Text(
                'Войти',
                style: TextStyle(color: Colors.white),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RegisterScreen(),
                  ),
                );
              },
              child: const Text('Нет аккаунта? Создать'),
            ),
          ],
        ),
      ),
    ),
  );
}
  }