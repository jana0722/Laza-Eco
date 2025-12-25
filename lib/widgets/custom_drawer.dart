import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/colors.dart';
import '../providers/auth_provider.dart';
import '../providers/order_provider.dart';
import '../providers/theme_provider.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final authProv = Provider.of<AuthProvider>(context);
    final themeProv = Provider.of<ThemeProvider>(context);
    final orderProv = Provider.of<OrderProvider>(context);
    final user = authProv.user;

    return Drawer(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      width: MediaQuery.of(context).size.width * 0.75,
      child: SafeArea(
        child: Column(
          children: [
            // Close Button
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: _buildHeaderButton(
                  context: context,
                  icon: Icons.menu_open_rounded,
                  onTap: () => Navigator.pop(context),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Profile Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 25,
                    backgroundImage: NetworkImage(
                      'https://i.pravatar.cc/150?u=raju',
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                user?.email?.split('@')[0] ?? 'User',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(
                                    context,
                                  ).textTheme.bodyLarge?.color,
                                ),
                              ),
                            ),
                            const SizedBox(width: 5),
                            const Icon(
                              Icons.verified,
                              color: Colors.green,
                              size: 16,
                            ),
                          ],
                        ),
                        Text(
                          'Verified Profile',
                          style: TextStyle(
                            fontSize: 11,
                            color: Theme.of(context).textTheme.bodySmall?.color,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: themeProv.isDarkMode
                          ? Colors.white.withOpacity(0.1)
                          : const Color(0xFFF5F6FA),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      '${orderProv.orders.length} Orders',
                      style: TextStyle(
                        fontSize: 11,
                        color: themeProv.isDarkMode
                            ? Colors.white70
                            : AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Menu Items
            _buildDrawerItem(
              context: context,
              icon: themeProv.isDarkMode
                  ? Icons.nightlight_round
                  : Icons.wb_sunny_outlined,
              title: 'Dark Mode',
              trailing: Switch(
                value: themeProv.isDarkMode,
                onChanged: (val) => themeProv.toggleTheme(),
                activeColor: AppColors.primary,
              ),
            ),
            _buildDrawerItem(
              context: context,
              icon: Icons.info_outline,
              title: 'Account Information',
              onTap: () => Navigator.pushNamed(context, '/profile'),
            ),
            _buildDrawerItem(
              context: context,
              icon: Icons.lock_outline,
              title: 'Password',
              onTap: () => Navigator.pushNamed(context, '/forgot_password'),
            ),
            _buildDrawerItem(
              context: context,
              icon: Icons.shopping_bag_outlined,
              title: 'Order',
              onTap: () => Navigator.pushNamed(context, '/orders'),
            ),
            _buildDrawerItem(
              context: context,
              icon: Icons.credit_card_outlined,
              title: 'My Cards',
              onTap: () => Navigator.pushNamed(context, '/payment'),
            ),
            _buildDrawerItem(
              context: context,
              icon: Icons.favorite_border_rounded,
              title: 'Wishlist',
              onTap: () => Navigator.pushNamed(context, '/favorites'),
            ),
            _buildDrawerItem(
              context: context,
              icon: Icons.settings_outlined,
              title: 'Settings',
              onTap: () => Navigator.pushNamed(context, '/settings'),
            ),

            const Spacer(),

            // Logout
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 30),
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'Logout',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                authProv.signOut();
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/get_started',
                  (route) => false,
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 30, vertical: 2),
      leading: Icon(
        icon,
        color: Theme.of(context).textTheme.bodyLarge?.color,
        size: 24,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          color: Theme.of(context).textTheme.bodyLarge?.color,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: trailing,
      onTap: onTap,
    );
  }

  Widget _buildHeaderButton({
    required BuildContext context,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withOpacity(0.1)
              : const Color(0xFFF5F6FA),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: Theme.of(context).textTheme.bodyLarge?.color,
          size: 20,
        ),
      ),
    );
  }
}
