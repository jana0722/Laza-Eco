import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_text_field.dart';
import '../../utils/ui_utils.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _rememberMe = true;

  Future<void> _signUp() async {
    try {
      await Provider.of<AuthProvider>(
        context,
        listen: false,
      ).signUp(_emailController.text.trim(), _passwordController.text.trim());
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      if (!mounted) return;
      UIUtils.showErrorDialog(context, 'Sign Up failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: CircleAvatar(
            backgroundColor: const Color(0xFFF5F6FA),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.textMain),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    const Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textMain,
                      ),
                    ),
                    const SizedBox(height: 50),

                    // Username Field
                    CustomTextField(
                      label: 'Username',
                      hint: 'Esther Howard',
                      controller: _usernameController,
                      suffix: const Icon(
                        Icons.check,
                        color: Color(0xFF34C559),
                        size: 20,
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Password Field
                    CustomTextField(
                      label: 'Password',
                      hint: 'HJ@#9783kja',
                      isPassword: true,
                      controller: _passwordController,
                      suffix: const Text(
                        'Strong',
                        style: TextStyle(
                          color: Color(0xFF34C559),
                          fontSize: 11,
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Email Field
                    CustomTextField(
                      label: 'Email Address',
                      hint: 'bill.sanders@example.com',
                      controller: _emailController,
                      suffix: const Icon(
                        Icons.check,
                        color: Color(0xFF34C559),
                        size: 20,
                      ),
                    ),
                    const SizedBox(height: 35),

                    // Remember me row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Remember me',
                          style: TextStyle(
                            color: AppColors.textMain,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Switch.adaptive(
                          value: _rememberMe,
                          activeColor: const Color(0xFF34C559),
                          onChanged: (value) {
                            setState(() {
                              _rememberMe = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Button
            Consumer<AuthProvider>(
              builder: (context, auth, _) {
                return GestureDetector(
                  onTap: auth.isLoading ? null : _signUp,
                  child: Container(
                    width: double.infinity,
                    height: 70,
                    color: AppColors.primary,
                    child: Center(
                      child: auth.isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              'Sign Up',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
