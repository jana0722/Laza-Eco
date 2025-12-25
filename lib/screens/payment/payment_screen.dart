import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../widgets/custom_button.dart';
import '../../models/payment_card.dart';
import '../../providers/payment_provider.dart';
import '../../providers/auth_provider.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final TextEditingController _ownerController = TextEditingController();
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  bool _saveCard = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProv = Provider.of<AuthProvider>(context, listen: false);
      final paymentProv = Provider.of<PaymentProvider>(context, listen: false);
      final userId = authProv.user?.uid;
      if (userId != null) {
        paymentProv.fetchCards(userId);
      }
    });
  }

  @override
  void dispose() {
    _ownerController.dispose();
    _cardNumberController.dispose();
    _expController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  void _updateControllers(PaymentCard? card) {
    if (card != null) {
      _ownerController.text = card.ownerName;
      _cardNumberController.text = card.cardNumber;
      _expController.text = card.expDate;
      _cvvController.text = card.cvv;
    } else {
      _ownerController.clear();
      _cardNumberController.clear();
      _expController.clear();
      _cvvController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<PaymentProvider, AuthProvider>(
      builder: (context, paymentProv, authProv, child) {
        final cards = paymentProv.cards;
        // Update controllers only if a card is selected and it's different from what's shown
        // Simplified: update on build if index changes
        if (cards.isNotEmpty && _ownerController.text.isEmpty) {
          _updateControllers(cards[paymentProv.selectedCardIndex]);
        }

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: _buildCircleButton(
                icon: Icons.arrow_back_ios_new_rounded,
                onTap: () => Navigator.pop(context),
              ),
            ),
            title: const Text(
              'Payment',
              style: TextStyle(
                color: AppColors.textMain,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                // Horizontal Carousel
                SizedBox(
                  height: 200,
                  child: cards.isEmpty && paymentProv.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: cards.length + 1,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemBuilder: (context, index) {
                            if (index < cards.length) {
                              return _buildCreditCard(
                                cards[index],
                                index == paymentProv.selectedCardIndex,
                                () {
                                  paymentProv.setSelectedCardIndex(index);
                                  _updateControllers(cards[index]);
                                },
                              );
                            } else {
                              return _buildAddCardPlaceholder(context);
                            }
                          },
                        ),
                ),
                const SizedBox(height: 20),
                // Add New Card Button (Purple Outline)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pushNamed(context, '/add-card'),
                    icon: const Icon(Icons.add_circle_outline, size: 20),
                    label: const Text('Add new card'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.primary),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                // Form Fields
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Card Owner'),
                      const SizedBox(height: 10),
                      _buildTextField(
                        controller: _ownerController,
                        hint: 'Mrh Raju',
                      ),
                      const SizedBox(height: 20),
                      _buildLabel('Card Number'),
                      const SizedBox(height: 10),
                      _buildTextField(
                        controller: _cardNumberController,
                        hint: '5254 7634 8734 7690',
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('EXP'),
                                const SizedBox(height: 10),
                                _buildTextField(
                                  controller: _expController,
                                  hint: '24/24',
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('CVV'),
                                const SizedBox(height: 10),
                                _buildTextField(
                                  controller: _cvvController,
                                  hint: '7763',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Save card info',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textMain,
                            ),
                          ),
                          Switch(
                            value: _saveCard,
                            onChanged: (val) => setState(() => _saveCard = val),
                            activeColor: Colors.green,
                            activeTrackColor: Colors.green.withOpacity(0.2),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: CustomButton(
                text: 'Save Card',
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCreditCard(
    PaymentCard card,
    bool isSelected,
    VoidCallback onTap,
  ) {
    String brandLogo;
    List<Color> gradient;

    switch (card.cardType) {
      case CardType.mastercard:
        brandLogo =
            'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2a/Mastercard-logo.svg/1000px-Mastercard-logo.svg.png';
        gradient = [
          const Color(0xFF232526),
          const Color(0xFF414345),
        ]; // Dark Grey
        break;
      case CardType.paypal:
        brandLogo =
            'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b5/PayPal.svg/1200px-PayPal.svg.png';
        gradient = [const Color(0xFF003087), const Color(0xFF0070BA)]; // Blue
        break;
      case CardType.bank:
        brandLogo = 'https://cdn-icons-png.flaticon.com/512/2830/2830284.png';
        gradient = [
          const Color(0xFF134E5E),
          const Color(0xFF71B280),
        ]; // Greenish
        break;
      default: // Visa
        brandLogo =
            'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Visa_Inc._logo.svg/2560px-Visa_Inc._logo.svg.png';
        gradient = [
          const Color(0xFF0F2027),
          const Color(0xFF203A43),
          const Color(0xFF2C5364),
        ];
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 300,
        margin: const EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: isSelected
              ? Border.all(color: AppColors.primary, width: 3)
              : null,
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? AppColors.primary.withOpacity(0.3)
                  : Colors.black.withOpacity(0.2),
              blurRadius: 15,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Decorative Circles for "Sora" look
            Positioned(
              right: -50,
              top: -50,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Chip Icon
                      Container(
                        width: 45,
                        height: 35,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFE0E0E0), Color(0xFFBDBDBD)],
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: CustomPaint(painter: ChipPainter()),
                      ),
                      Image.network(
                        brandLogo,
                        height: 20,
                        color: card.cardType == CardType.visa
                            ? Colors.white
                            : null,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.credit_card,
                              color: Colors.white,
                              size: 30,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    card.cardNumber.replaceAll(RegExp(r'.(?=.{4})'), '*'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      letterSpacing: 4,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: Colors.black26,
                          offset: Offset(0, 2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'CARD HOLDER',
                            style: TextStyle(
                              color: Colors.white54,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            card.ownerName.toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'EXPIRES',
                            style: TextStyle(
                              color: Colors.white54,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            card.expDate,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddCardPlaceholder(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/add-card'),
      child: Container(
        width: 300,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F6FA),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.grey.withOpacity(0.3),
            style: BorderStyle.none,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, size: 30, color: AppColors.primary),
            ),
            const SizedBox(height: 10),
            const Text(
              'Add New Card',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.bold,
        color: AppColors.textMain,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  Widget _buildCircleButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 45,
        height: 45,
        decoration: const BoxDecoration(
          color: Color(0xFFF5F6FA),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.textMain, size: 20),
      ),
    );
  }
}

class ChipPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black12
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawLine(
      Offset(size.width * 0.33, 0),
      Offset(size.width * 0.33, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.66, 0),
      Offset(size.width * 0.66, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.5),
      Offset(size.width, size.height * 0.5),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
