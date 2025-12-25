import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_fonts/google_fonts.dart';

import 'constants/colors.dart';
import 'providers/auth_provider.dart';
import 'providers/product_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/review_provider.dart';
import 'providers/order_provider.dart';

import 'providers/address_provider.dart';
import 'providers/payment_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/splash/get_started_screen.dart';
import 'screens/auth/social_auth_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/sign_up_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/auth/verification_code_screen.dart';
import 'screens/auth/new_password_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/product_details/product_details_screen.dart';
import 'screens/reviews/reviews_screen.dart';
import 'screens/reviews/add_review_screen.dart';
import 'screens/payment/payment_screen.dart';
import 'screens/payment/add_card_screen.dart';
import 'screens/address/address_screen.dart';
import 'screens/cart/cart_screen.dart';
import 'screens/favorites/favorites_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/profile/settings_screen.dart';
import 'screens/checkout/order_confirmed_screen.dart';
import 'screens/orders/orders_screen.dart';

import 'screens/brand/brand_products_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
  } catch (e) {
    print('Firebase initialization failed: $e');
  }
  runApp(const LazaApp());
}

class LazaApp extends StatelessWidget {
  const LazaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProxyProvider2<
          AuthProvider,
          ProductProvider,
          CartProvider
        >(
          create: (context) => CartProvider(
            Provider.of<ProductProvider>(context, listen: false),
            null,
          ),
          update: (context, auth, products, previous) =>
              CartProvider(products, auth.user?.uid),
        ),
        ChangeNotifierProxyProvider2<
          AuthProvider,
          ProductProvider,
          FavoritesProvider
        >(
          create: (context) => FavoritesProvider(
            Provider.of<ProductProvider>(context, listen: false),
            null,
          ),
          update: (context, auth, products, previous) =>
              FavoritesProvider(products, auth.user?.uid),
        ),
        ChangeNotifierProvider(create: (_) => ReviewProvider()),
        ChangeNotifierProvider(create: (_) => AddressProvider()),
        ChangeNotifierProvider(create: (_) => PaymentProvider()),
        ChangeNotifierProxyProvider2<
          AuthProvider,
          ProductProvider,
          OrderProvider
        >(
          create: (context) => OrderProvider(
            Provider.of<ProductProvider>(context, listen: false),
            null,
          ),
          update: (context, auth, products, previous) =>
              OrderProvider(products, auth.user?.uid),
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Laza',
            debugShowCheckedModeBanner: false,
            theme: _buildTheme(Brightness.light),
            darkTheme: _buildTheme(Brightness.dark),
            themeMode: themeProvider.isDarkMode
                ? ThemeMode.dark
                : ThemeMode.light,
            initialRoute: '/',
            onGenerateRoute: (settings) {
              if (settings.name == '/brand_products') {
                final args = settings.arguments as Map<String, String>;
                return MaterialPageRoute(
                  builder: (context) => BrandProductsScreen(arguments: args),
                );
              }
              return null;
            },
            routes: {
              '/': (context) => const SplashScreen(),
              '/get_started': (context) => const GetStartedScreen(),
              '/social_auth': (context) => const SocialAuthScreen(),
              '/login': (context) => const LoginScreen(),
              '/signup': (context) => const SignUpScreen(),
              '/forgot_password': (context) => const ForgotPasswordScreen(),
              '/verification_code': (context) => const VerificationCodeScreen(),
              '/new_password': (context) => const NewPasswordScreen(),
              '/home': (context) => const HomeScreen(),
              '/product_details': (context) => const ProductDetailsScreen(),
              '/reviews': (context) => const ReviewsScreen(),
              '/add-review': (context) => const AddReviewScreen(),
              '/cart': (context) => const CartScreen(),
              '/address': (context) => const AddressScreen(),
              '/payment': (context) => const PaymentScreen(),
              '/add-card': (context) => const AddCardScreen(),
              '/favorites': (context) => const FavoritesScreen(),
              '/profile': (context) => const ProfileScreen(),
              '/order-confirmed': (context) => const OrderConfirmedScreen(),
              '/orders': (context) => const OrdersScreen(),
              '/settings': (context) => const SettingsScreen(),
            },
          );
        },
      ),
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    var baseTheme = ThemeData(
      brightness: brightness,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: brightness == Brightness.dark
          ? const Color(0xFF1D1E20)
          : AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: brightness,
      ),
      useMaterial3: true,
    );

    return baseTheme.copyWith(
      textTheme: GoogleFonts.interTextTheme(
        baseTheme.textTheme.apply(
          bodyColor: brightness == Brightness.dark
              ? Colors.white
              : AppColors.textMain,
          displayColor: brightness == Brightness.dark
              ? Colors.white
              : AppColors.textMain,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
          color: brightness == Brightness.dark
              ? Colors.white
              : AppColors.textMain,
        ),
        titleTextStyle: TextStyle(
          color: brightness == Brightness.dark
              ? Colors.white
              : AppColors.textMain,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
