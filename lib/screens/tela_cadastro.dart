import 'package:flutter/material.dart';
import '../main.dart';
import '../storage.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _raController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _error;

  void _handleRegister() {
    if (_nameController.text.trim().isEmpty ||
        _emailController.text.trim().isEmpty ||
        _passwordController.text.isEmpty) {
      setState(() => _error = 'Preencha todos os campos.');
      return;
    }
    final success = AppRepository.instance.registerUser(AppUser(
      name: _nameController.text.trim(),
      ra: _raController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
    ));
    if (success) {
      Navigator.pop(context);
    } else {
      setState(() => _error = 'Email já cadastrado.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 48),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.arrow_back,
                      color: AppColors.orange, size: 22),
                ),
                const SizedBox(height: 32),
                Container(width: 40, height: 4, color: AppColors.orange),
                const SizedBox(height: 16),
                const Text(
                  'CADASTRO',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: AppColors.textPrimary,
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 40),
                _buildField(_nameController, 'NOME COMPLETO', false),
                const SizedBox(height: 20),
                _buildField(_raController, 'RA', false),
                const SizedBox(height: 20),
                _buildField(_emailController, 'EMAIL', false),
                const SizedBox(height: 20),
                _buildField(_passwordController, 'SENHA', true),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Text(_error!,
                      style: const TextStyle(
                          color: AppColors.orange, fontSize: 12)),
                ],
                const SizedBox(height: 32),
                GestureDetector(
                  onTap: _handleRegister,
                  child: Container(
                    width: double.infinity,
                    height: 52,
                    color: AppColors.orange,
                    alignment: Alignment.center,
                    child: const Text(
                      'CRIAR CONTA',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 3,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(
      TextEditingController controller, String label, bool obscure) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11,
              letterSpacing: 2,
            )),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscure,
          style: const TextStyle(color: AppColors.textPrimary),
          cursorColor: AppColors.orange,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.surface,
            border: const OutlineInputBorder(
              borderRadius: BorderRadius.zero,
              borderSide: BorderSide(color: AppColors.divider),
            ),
            enabledBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.zero,
              borderSide: BorderSide(color: AppColors.divider),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.zero,
              borderSide: BorderSide(color: AppColors.orange, width: 1.5),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ],
    );
  }
}
