import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _handleRouting();
  }

  _handleRouting() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    final authProv = Provider.of<AuthProvider>(context, listen: false);

    if (authProv.isAuthenticated) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      Navigator.pushReplacementNamed(context, '/get_started');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF9775FA), // Lighter purple at top
              Color(0xFF7C5CDB), // Darker purple at bottom
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Laza logo with smile curve
              CustomPaint(
                size: const Size(120, 80),
                painter: LazaLogoPainter(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom painter for the Laza logo with smile
class LazaLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Draw "laza" text
    final textPainter = TextPainter(
      text: const TextSpan(
        text: 'laza',
        style: TextStyle(
          color: Colors.white,
          fontSize: 48,
          fontWeight: FontWeight.w300,
          letterSpacing: 2,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();

    // Center the text
    final textOffset = Offset((size.width - textPainter.width) / 2, 0);
    textPainter.paint(canvas, textOffset);

    // Draw the smile curve below the text
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final curveY = textPainter.height + 8;
    final curveStartX = size.width * 0.35;
    final curveEndX = size.width * 0.65;
    final curveControlY = curveY + 12;

    path.moveTo(curveStartX, curveY);
    path.quadraticBezierTo(size.width / 2, curveControlY, curveEndX, curveY);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
