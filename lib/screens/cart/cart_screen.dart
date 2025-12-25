import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../providers/cart_provider.dart';
import '../../providers/address_provider.dart';
import '../../providers/payment_provider.dart';
import '../../providers/order_provider.dart';
import '../../models/order.dart';
import '../../models/payment_card.dart';
import '../../widgets/custom_button.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          'Cart',
          style: TextStyle(
            color: AppColors.textMain,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        centerTitle: true,
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          if (cart.items.isEmpty) {
            return const Center(
              child: Text(
                'Your Cart is Empty',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            );
          }

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product List
                  ...cart.items.map(
                    (item) => _buildCartItem(context, cart, item),
                  ),
                  const SizedBox(height: 25),

                  // Delivery Address
                  _buildSectionHeader('Delivery Address'),
                  const SizedBox(height: 15),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/address'),
                    child: Consumer<AddressProvider>(
                      builder: (context, addressProv, _) {
                        final primary = addressProv.primaryAddress;
                        return _buildDeliveryAddress(
                          address: primary?.address ?? 'Add Address',
                          city: primary?.city ?? 'Set location',
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Payment Method
                  _buildSectionHeader('Payment Method'),
                  const SizedBox(height: 15),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/payment'),
                    child: Consumer<PaymentProvider>(
                      builder: (context, paymentProv, _) {
                        final card = paymentProv.selectedCard;
                        return _buildPaymentMethod(card: card);
                      },
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Order Info
                  _buildSectionHeader('Order Info'),
                  const SizedBox(height: 15),
                  _buildOrderInfo(cart),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Consumer<CartProvider>(
        builder: (context, cart, child) {
          if (cart.items.isEmpty) return const SizedBox.shrink();
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: CustomButton(
                text: 'Checkout',
                onPressed: () async {
                  final orderProv = Provider.of<OrderProvider>(
                    context,
                    listen: false,
                  );

                  // Map cart items to OrderItems
                  final orderItems = cart.items
                      .map(
                        (item) => OrderItem(
                          product: item.product,
                          quantity: item.quantity,
                        ),
                      )
                      .toList();

                  // Place the real order
                  await orderProv.placeOrder(
                    items: orderItems,
                    subtotal: cart.totalAmount,
                    shippingCost: 10.0,
                    totalAmount: cart.totalAmount + 10.0,
                  );

                  // Clear cart and navigate
                  cart.clearCart();
                  Navigator.pushNamed(context, '/order-confirmed');
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCartItem(BuildContext context, CartProvider cart, dynamic item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          // Image
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            padding: const EdgeInsets.all(8),
            child: Image.network(
              item.product.imageUrl,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.broken_image_outlined, color: Colors.grey),
            ),
          ),
          const SizedBox(width: 15),
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: AppColors.textMain,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '\$${item.product.price} (-\$4.00 Tax)',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildQuantityButton(
                      icon: Icons.expand_more_rounded,
                      onTap: () {
                        if (item.quantity > 1) {
                          cart.updateQuantity(
                            item.product.id,
                            item.quantity - 1,
                          );
                        }
                      },
                    ),
                    const SizedBox(width: 15),
                    Text(
                      '${item.quantity}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 15),
                    _buildQuantityButton(
                      icon: Icons.expand_less_rounded,
                      onTap: () => cart.updateQuantity(
                        item.product.id,
                        item.quantity + 1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Remove button
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const SizedBox(height: 60),
              _buildCircleButton(
                icon: Icons.delete_outline_rounded,
                onTap: () => cart.removeFromCart(item.product.id),
                size: 35,
                backgroundColor: Colors.transparent,
                iconColor: AppColors.textSecondary,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFD8D9E0)),
        ),
        child: Icon(icon, size: 18, color: AppColors.textSecondary),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: AppColors.textMain,
          ),
        ),
        const Icon(Icons.arrow_forward_ios_rounded, size: 14),
      ],
    );
  }

  Widget _buildDeliveryAddress({String? address, String? city}) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F6FA),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Image.network(
            'https://media.wired.com/photos/59269770af95806129f502ba/master/w_2560%2Cc_limit/GoogleMap-660x440.jpg', // Placeholder for map
            fit: BoxFit.cover,
            errorBuilder: (c, e, s) =>
                const Icon(Icons.location_on, color: Colors.orange),
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                address ?? 'Chhatak, Sunamgonj 12/8AB',
                style: const TextStyle(
                  fontSize: 15,
                  color: AppColors.textMain,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                city ?? 'Sylhet',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const Icon(Icons.check_circle, color: Colors.green, size: 24),
      ],
    );
  }

  Widget _buildPaymentMethod({PaymentCard? card}) {
    String brandLogo;
    switch (card?.cardType) {
      case CardType.mastercard:
        brandLogo =
            'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2a/Mastercard-logo.svg/1000px-Mastercard-logo.svg.png';
        break;
      case CardType.paypal:
        brandLogo =
            'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b5/PayPal.svg/1200px-PayPal.svg.png';
        break;
      case CardType.visa:
        brandLogo =
            'https://upload.wikimedia.org/wikipedia/commons/4/41/Visa_Logo.png';
        break;
      default:
        brandLogo = '';
    }

    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F6FA),
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.all(10),
          child: brandLogo.isNotEmpty
              ? Image.network(
                  brandLogo,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.credit_card, color: Colors.blue),
                )
              : const Icon(Icons.credit_card, color: Colors.blue),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                card?.ownerName ?? 'Add Card',
                style: const TextStyle(
                  fontSize: 15,
                  color: AppColors.textMain,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                card?.cardNumber != null
                    ? card!.cardNumber.replaceAll(RegExp(r'.(?=.{4})'), '*')
                    : '**** **** **** ****',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        if (card != null)
          const Icon(Icons.check_circle, color: Colors.green, size: 24),
      ],
    );
  }

  Widget _buildOrderInfo(CartProvider cart) {
    const labelStyle = TextStyle(color: AppColors.textSecondary, fontSize: 15);
    final valueStyle = const TextStyle(
      color: AppColors.textMain,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    );

    return Column(
      children: [
        _buildOrderRow(
          'Subtotal',
          '\$${cart.totalAmount.toStringAsFixed(0)}',
          labelStyle,
          valueStyle,
        ),
        const SizedBox(height: 12),
        _buildOrderRow('Shipping cost', '\$10', labelStyle, valueStyle),
        const SizedBox(height: 12),
        _buildOrderRow(
          'Total',
          '\$${(cart.totalAmount + 10).toStringAsFixed(0)}',
          labelStyle,
          valueStyle,
        ),
      ],
    );
  }

  Widget _buildOrderRow(
    String label,
    String value,
    TextStyle labelStyle,
    TextStyle valueStyle,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: labelStyle),
        Text(value, style: valueStyle),
      ],
    );
  }

  Widget _buildCircleButton({
    required IconData icon,
    required VoidCallback onTap,
    double size = 45,
    Color backgroundColor = const Color(0xFFF5F6FA),
    Color iconColor = AppColors.textMain,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor, size: size * 0.45),
      ),
    );
  }
}
