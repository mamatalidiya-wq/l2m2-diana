import 'package:flutter/material.dart';
import 'package:l2m2/theme/app_colors.dart';
import 'package:l2m2/widgets/app_input.dart';
import 'package:l2m2/data/auth.dart';
import 'package:l2m2/models/user.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:l2m2/screens/register/terms_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});



  @override
  State<RegisterScreen> createState() => _RegisterScreenState ();
  }
  class _RegisterScreenState extends State<RegisterScreen> {
    final _formKey = GlobalKey<FormState>();
    final _nameController = TextEditingController();
    final _emailController = TextEditingController();
    final _passwordController = TextEditingController();
    final _ConfirmPasswordController = TextEditingController();
    final _phoneController = TextEditingController();
    bool _acceptedTerms = false;

    final _phoneMask = MaskTextInputFormatter(
      mask: '+996 (###) ##-##-##',
      filter: {'#': RegExp(r'[0-9]')},
);
     
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _ConfirmPasswordController.dispose();
    _phoneController.dispose();
    super.dispose(); 
  }
   String ? _validateName(String? value){
    final name  = (value ?? '').trim();
    if(name .isEmpty) return "Введите имя";
    return null;
  }
  String? _validateEmail(String? value) {
  final email = (value ?? '').trim();
  if (email.isEmpty) return 'Введите email';
  final pattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  if (!pattern.hasMatch(email)) return 'Неправильный email';
  return null;
}
  String ? _validatePassword(String? value){
    final password = (value ?? " ");
    if(password.isEmpty) return "Придумайте пароль";
    if (password.contains(" ")) return "Пароль без пробелов";
    if (password.length < 8) return "Минимум 8 символов";
    if (! password.contains(RegExp(r'[A-Za-z]'))) return "Добавьте латинскую букву";
     if (! password.contains(RegExp(r'[0-9]'))) return "Добавьте цифры";
    return null;
  }
    String? _validateConfirmPassword(String? value) {
  if (value != _passwordController.text) {
    return 'Пароли не совпадают';
  }
  return null;
}
  String? _validatePhone(String? value) {
  if (!_phoneMask.isFill()) {
    return 'Введите номер полностью';
  }
  return null;
}
 void _submit() {
  if (!_formKey.currentState!.validate()) return;
  if (!_acceptedTerms) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Примите условия регистрации'),
    ),
  );
  return;
}

  final user = User(
    name: _nameController.text.trim(),
    email: _emailController.text.trim(),
    phone: _phoneMask.getMaskedText(),
    password: _passwordController.text,
  );

  if (Auth.register(user)) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Регистрация прошла успешно! Добро пожаловать, ${user.name}',
        ),
      ),
    );
    Navigator.pop(context);
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Такой email уже зарегистрирован'),
      ),
    );
  }
}
  Future<void> _openTerms() async {
  final result = await Navigator.push<bool>(
    context,
    MaterialPageRoute(
      builder: (context) => const TermsScreen(),
    ),
  );

  if (!mounted) return;

  if (result == true) {
    setState(() {
      _acceptedTerms = true;
    });
  }
}
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Регистрация'),),
      body: Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          children:[
         AppInput(
          label: 'Имя',
          icon: Icons.person,
          controller: _nameController,
          validator: _validateName,
),
          SizedBox(height: 12 ),
          AppInput(label: 'Email', 
          icon: Icons.email, 
          controller: _emailController,
          validator: _validateEmail,),

          const SizedBox(height: 12),
          AppInput(
            label: 'Номер телефона',
            icon: Icons.phone,
            controller: _phoneController,
            validator: _validatePhone,
            inputFormatters: [_phoneMask],),

          SizedBox(height: 12 ),

          AppInput(
            label: 'Password',
            icon: Icons.lock,
            controller: _passwordController,
            validator: _validatePassword,
            isPassword: true,),

            const SizedBox(height: 12),

            AppInput(
              label: 'Повторите пароль',
              icon: Icons.lock,
              controller: _ConfirmPasswordController,
              validator: _validateConfirmPassword,
              isPassword: true,),

          SizedBox(height: 20),
          CheckboxListTile(
            title: const Text('Я принимаю условия'),
            value: _acceptedTerms,
            activeColor: AppColors.mint,
            controlAffinity: ListTileControlAffinity.leading,
            onChanged: (value) {
            setState(() {
            _acceptedTerms = value ?? false;
      });
  },
),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.mint,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18)
              ),
              padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 32),
            ),
            onPressed: _submit, 
            child: const Text('Зарегистрироваться', style: TextStyle(color: Colors.white),),),
            RichText(text: TextSpan(
              style: const TextStyle(color: AppColors.dark,fontSize: 14),
              children: [
                const WidgetSpan(child: Icon(Icons.lock, size:  16, color: AppColors.green),
                ),
                const TextSpan(text: 'Нажимая кнопку , вы принимаете '),
                WidgetSpan(
                  alignment: PlaceholderAlignment.baseline,
                  baseline: TextBaseline.alphabetic,
                  child: GestureDetector(
                    onTap: _openTerms,
                    child: Text(
                      'условия',
                      style: TextStyle(color : AppColors.green, fontWeight: FontWeight.bold),
                    )
                  )
                )
              ]
            ))
        ],
      ),
      )
    ),
    );
  }

 }
