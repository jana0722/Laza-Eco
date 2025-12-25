import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../constants/colors.dart';
import '../../widgets/custom_text_field.dart';
import '../../utils/ui_utils.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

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
                      'Forgot Password',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textMain,
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Illustration
                    Image.asset(
                      'assets/images/cloud_lock.png',
                      height: 200,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 40),

                    // Email Field
                    CustomTextField(
                      label: 'Email Address',
                      hint: 'bill.sanders@example.com',
                      controller: _emailController,
                    ),

                    const SizedBox(height: 60),

                    const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      child: Text(
                        'Please write your email to receive a confirmation code to set a new password.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Button
            GestureDetector(
              onTap: () async {
                final email = _emailController.text.trim();
                if (email.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter your email')),
                  );
                  return;
                }

                try {
                  await Provider.of<AuthProvider>(
                    context,
                    listen: false,
                  ).resetPassword(email);
                  if (!mounted) return;
                  UIUtils.showSuccessDialog(
                    context,
                    'Success',
                    'Reset email sent! Check your inbox.',
                    onConfirm: () =>
                        Navigator.pushNamed(context, '/verification_code'),
                  );
                } catch (e) {
                  if (!mounted) return;
                  UIUtils.showErrorDialog(context, 'Error: $e');
                }
              },
              child: Container(
                width: double.infinity,
                height: 70,
                color: AppColors.primary,
                child: const Center(
                  child: Text(
                    'Confirm Mail',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
