import 'package:flutter/material.dart';

import 'auth_shell.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _finish() =>
      Navigator.pushReplacementNamed(context, 'mode-selection');

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      title: 'Buat akun barumu',
      subtitle:
          'Daftar sekarang untuk memantau siklus dan masa suburmu dengan mudah.',
      children: [
        AuthField(
          label: 'Nama Lengkap',
          hint: 'Masukkan nama lengkap',
          icon: Icons.person_outline_rounded,
          controller: nameController,
          capitalization: TextCapitalization.words,
        ),
        AuthField(
          label: 'Email',
          hint: 'Masukkan alamat email',
          icon: Icons.mail_outline_rounded,
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
        ),
        AuthField(
          label: 'Password',
          hint: 'Masukkan kata sandi',
          icon: Icons.lock_outline_rounded,
          controller: passwordController,
          isPassword: true,
        ),
        const SizedBox(height: 6),
        PrimaryButton(label: 'Daftar', onPressed: _finish),
        GoogleSection(label: 'Daftar dengan Google', onPressed: _finish),
        const SizedBox(height: 10),
        FooterLink(
          question: 'Sudah punya akun? ',
          action: 'Masuk',
          onTap: () => Navigator.pushReplacementNamed(context, 'login'),
        ),
      ],
    );
  }
}