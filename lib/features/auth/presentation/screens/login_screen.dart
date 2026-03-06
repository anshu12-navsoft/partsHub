import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:partshub/core/widgets/custom_button.dart';
import 'package:partshub/core/widgets/custom_outlined_button.dart';
import 'package:partshub/core/widgets/custom_text_field.dart';
import '../../data/services/biometric_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final BiometricService _biometricService = BiometricService();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _isAuthenticating = false;
  bool _obscurePassword = true;

  // ================= PASSWORD LOGIN =================
  Future<void> _loginWithPassword() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      _showMessage("Please enter email and password");
      return;
    }

    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    setState(() => _isLoading = false);
    _navigateToHome();
  }

  // ================= BIOMETRIC LOGIN =================
  Future<void> _checkBiometric() async {
    final isAvailable = await _biometricService.isBiometricAvailable();

    if (!isAvailable) {
      _showMessage("Biometric not available");
      return;
    }

    setState(() => _isAuthenticating = true);

    final authenticated = await _biometricService.authenticate();

    setState(() => _isAuthenticating = false);

    if (authenticated) {
      _navigateToHome();
    } else {
      _showMessage("Authentication Failed");
    }
  }

  void _navigateToHome() {
    context.go('/select-role');
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.lock_outline,
                      size: 64,
                      color: Color(0xFF2575FC),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Welcome Back",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Login to continue",
                      style: TextStyle(color: Colors.grey.shade600),
                    ),

                    const SizedBox(height: 32),

                    // Email
                    CustomTextField(
                      controller: _emailController,
                      hintText: "Enter your email",
                      labelText: "Email",
                      keyboardType: TextInputType.emailAddress,
                      prefixIcon: const Icon(Icons.email_outlined),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email is required";
                        }
                        if (!value.contains('@')) {
                          return "Enter a valid email";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // Password
                    CustomTextField(
                      controller: _passwordController,
                      hintText: "Enter your password",
                      labelText: "Password",
                      isPassword: true,
                      prefixIcon: const Icon(Icons.lock_outline),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password is required";
                        }
                        if (value.length < 6) {
                          return "Password must be at least 6 characters";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 28),

                    // Login Button
                    CustomButton(
                      title: "Login",
                      isLoading: _isLoading,
                      backgroundColor: const Color(0xFF2575FC),
                      borderRadius: 14,
                      height: 52,
                      onTap: _loginWithPassword,
                    ),

                    const SizedBox(height: 24),

                    Row(
                      children: [
                        Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            "OR",
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ),
                        Expanded(child: Divider()),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Biometric Button
                    CustomOutlinedButton(
                      title: "Login with Biometric",
                      icon: const Icon(Icons.fingerprint, size: 26),
                      isLoading: _isAuthenticating,
                      onTap: _checkBiometric,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
