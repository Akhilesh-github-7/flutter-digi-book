import 'package:digibook/core/constants/app_colors.dart';
import 'package:digibook/core/constants/app_text_styles.dart';
import 'package:digibook/core/utils/validators.dart';
import 'package:digibook/presentation/widgets/custom_text_fields.dart';
import 'package:digibook/presentation/widgets/loading_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digibook/presentation/providers/auth_providers.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    
    final result = await ref.read(loginUseCaseProvider).execute(
          _emailController.text,
          _passwordController.text,
        );

    result.fold(
      (error) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      ),
      (success) => Navigator.pushReplacementNamed(context, '/home'),
    );

    setState(() => _isLoading = false);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Library Login', style: AppTextStyles.heading1),
              const SizedBox(height: 40),
              CustomTextField(
                controller: _emailController,
                label: 'Email',
                validator: Validators.emailValidator,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: _passwordController,
                label: 'Password',
                obscureText: true,
                validator: Validators.passwordValidator,
              ),
              const SizedBox(height: 30),
              LoadingButton(
                isLoading: _isLoading,
                text: 'Sign In',
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}