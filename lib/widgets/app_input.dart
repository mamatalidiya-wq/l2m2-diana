import 'package:flutter/material.dart';
import 'package:l2m2/theme/app_colors.dart';

class AppInput extends StatefulWidget {
  final String label;
  final IconData icon;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool isPassword;

  const AppInput({
    super.key,
    required this.label,
    required this.icon,
    required this.controller,
    this.validator,
    this.isPassword = false,
  });

  @override
  State<AppInput> createState() => _AppInputState();
}

class _AppInputState extends State<AppInput> {
  bool _hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 8,
      shadowColor: AppColors.lavender,
      borderRadius: BorderRadius.circular(18),
      child: TextFormField(
        controller: widget.controller,
        validator: widget.validator,
        obscureText: widget.isPassword && _hidePassword,
        decoration: InputDecoration(
          labelText: widget.label,
          prefixIcon: Icon(widget.icon),
          suffixIcon: widget.isPassword ? IconButton( onPressed: () => setState(() => _hidePassword = !_hidePassword, ),
                  icon: Icon( _hidePassword ? Icons.visibility : Icons.visibility_off ),
                )
              : null,
        ),
      ),
    );
  }
}