import 'package:flutter/material.dart';
import 'package:l2m2/theme/app_colors.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Условия использования'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Условия регистрации',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              '1. Пользователь должен указывать верные данные.\n\n'
              '2. Пользователь несёт ответственность за свой пароль.\n\n'
              '3. Запрещается использовать чужие аккаунты.\n\n'
              '4. Пользователь обязуется соблюдать правила приложения.',
              style: TextStyle(fontSize: 16),
            ),
            const Spacer(),
            Center(
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.mint,
                ),
                onPressed: () {
                  Navigator.pop(context, true);
                },
                child: const Text('Принимаю'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}