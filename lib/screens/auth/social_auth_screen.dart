import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../providers/auth_provider.dart';

class SocialAuthScreen extends StatelessWidget {
  const SocialAuthScreen({super.key});

  void _handleSocialLogin(BuildContext context, String providerName) async {
    final authProv = Provider.of<AuthProvider>(context, listen: false);

    // Show loading indicator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      await authProv.signInAnonymously();
      if (context.mounted) {
        // Pop loading indicator
        Navigator.pop(context);
        // Navigate to home
        Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context); // Pop loading

        final errorStr = e.toString();
        if (errorStr.contains('admin-restricted-operation')) {
          // Bypass for user convenience if Firebase is not fully configured
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Firebase Auth restricted. Entering Preview Mode...',
              ),
              backgroundColor: Colors.orange,
              duration: Duration(seconds: 2),
            ),
          );
          // Still navigate to home to unblock the user
          Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: ${errorStr.replaceAll('Exception: ', '')}'),
              backgroundColor: Colors.redAccent,
            ),
          );
        }
      }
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
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      'Let’s Get Started',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textMain,
                      ),
                    ),
                    const Spacer(),

                    _buildSocialButton(
                      label: 'Facebook',
                      icon: Icons.facebook,
                      color: const Color(0xFF4267B2),
                      onPressed: () => _handleSocialLogin(context, 'Facebook'),
                    ),
                    const SizedBox(height: 15),
                    _buildSocialButton(
                      label: 'Twitter',
                      icon: Icons.alternate_email, // Approximate for Twitter
                      color: const Color(0xFF1DA1F2),
                      onPressed: () => _handleSocialLogin(context, 'Twitter'),
                    ),
                    const SizedBox(height: 15),
                    _buildSocialButton(
                      label: 'Google',
                      icon: Icons.g_mobiledata, // Approximate for Google
                      color: const Color(0xFFEA4335),
                      onPressed: () => _handleSocialLogin(context, 'Google'),
                    ),

                    const Spacer(),

                    // Already have account
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Already have an account? ',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pushNamed(context, '/login'),
                          child: const Text(
                            'Signin',
                            style: TextStyle(
                              color: AppColors.textMain,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // Bottom Button
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/signup'),
              child: Container(
                width: double.infinity,
                height: 70,
                color: AppColors.primary,
                child: const Center(
                  child: Text(
                    'Create an Account',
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

  Widget _buildSocialButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, color: Colors.white),
        label: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          elevation: 0,
        ),
      ),
    );
  }
}
