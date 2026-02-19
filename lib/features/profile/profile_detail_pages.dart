import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';

/// A generic detail page used by profile menu items that don't have
/// full implementations yet (Addresses, Payment Methods, Notifications, Help).
class ProfileDetailPage extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<_DetailItem> items;

  const ProfileDetailPage({
    super.key,
    required this.title,
    required this.icon,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: Text(title,
            style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.w700)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: items.isEmpty
          ? _EmptyState(icon: icon, title: title)
          : ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) => _DetailTile(item: items[i]),
            ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  const _EmptyState({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 56, color: AppColors.accent),
          ),
          const SizedBox(height: 24),
          Text(
            'No $title Yet',
            style: GoogleFonts.playfairDisplay(
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Items will appear here once added.',
            style: GoogleFonts.montserrat(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailTile extends StatelessWidget {
  final _DetailItem item;
  const _DetailTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: item.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, color: item.color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                if (item.subtitle != null)
                  Text(
                    item.subtitle!,
                    style: GoogleFonts.montserrat(
                      fontSize: 12,
                      color: AppColors.textLight,
                    ),
                  ),
              ],
            ),
          ),
          if (item.trailing != null)
            Text(
              item.trailing!,
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                color: AppColors.accent,
              ),
            ),
        ],
      ),
    );
  }
}

class _DetailItem {
  final String title;
  final String? subtitle;
  final IconData icon;
  final Color color;
  final String? trailing;

  const _DetailItem({
    required this.title,
    this.subtitle,
    required this.icon,
    this.color = AppColors.accentDark,
    this.trailing,
  });
}

// ---- Concrete pages ----

class MyOrdersPage extends StatelessWidget {
  const MyOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileDetailPage(
      title: 'My Orders',
      icon: Icons.shopping_bag_outlined,
      items: [
        _DetailItem(
          title: 'Order #LH-849271',
          subtitle: 'Velvet Cloud Sofa • Delivered',
          icon: Icons.check_circle_outline,
          color: AppColors.success,
          trailing: '₹189,999',
        ),
        _DetailItem(
          title: 'Order #LH-738104',
          subtitle: 'Aurora Floor Lamp • In Transit',
          icon: Icons.local_shipping_outlined,
          color: AppColors.info,
          trailing: '₹57,999',
        ),
        _DetailItem(
          title: 'Order #LH-625893',
          subtitle: 'Marble Aria Coffee Table • Processing',
          icon: Icons.hourglass_top_rounded,
          color: AppColors.warning,
          trailing: '₹154,999',
        ),
      ],
    );
  }
}

class AddressesPage extends StatelessWidget {
  const AddressesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileDetailPage(
      title: 'Addresses',
      icon: Icons.location_on_outlined,
      items: [
        _DetailItem(
          title: 'Home',
          subtitle: '123 Luxury Lane, Mumbai 400001',
          icon: Icons.home_outlined,
          trailing: 'Default',
        ),
        _DetailItem(
          title: 'Office',
          subtitle: '456 Business Park, Gurugram 122002',
          icon: Icons.business_outlined,
        ),
      ],
    );
  }
}

class PaymentMethodsPage extends StatelessWidget {
  const PaymentMethodsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileDetailPage(
      title: 'Payment Methods',
      icon: Icons.credit_card_outlined,
      items: [
        _DetailItem(
          title: 'Visa •••• 4242',
          subtitle: 'Expires 12/28',
          icon: Icons.credit_card_rounded,
          trailing: 'Default',
        ),
        _DetailItem(
          title: 'UPI',
          subtitle: 'user@ybl',
          icon: Icons.account_balance_outlined,
          color: AppColors.info,
        ),
      ],
    );
  }
}

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileDetailPage(
      title: 'Notifications',
      icon: Icons.notifications_outlined,
      items: [
        _DetailItem(
          title: 'Order Shipped!',
          subtitle: 'Your Aurora Floor Lamp is on its way • 2h ago',
          icon: Icons.local_shipping_outlined,
          color: AppColors.info,
        ),
        _DetailItem(
          title: 'Flash Sale 🔥',
          subtitle: 'Up to 30% off on all Sofas this weekend • 1d ago',
          icon: Icons.local_offer_outlined,
          color: AppColors.error,
        ),
        _DetailItem(
          title: 'Order Delivered',
          subtitle: 'Velvet Cloud Sofa has been delivered • 3d ago',
          icon: Icons.check_circle_outline,
          color: AppColors.success,
        ),
        _DetailItem(
          title: 'New Arrivals',
          subtitle: 'Check out our latest Nordic collection • 5d ago',
          icon: Icons.new_releases_outlined,
          color: AppColors.accent,
        ),
      ],
    );
  }
}

class HelpSupportPage extends StatelessWidget {
  const HelpSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileDetailPage(
      title: 'Help & Support',
      icon: Icons.help_outline_rounded,
      items: [
        _DetailItem(
          title: 'Frequently Asked Questions',
          subtitle: 'Quick answers to common questions',
          icon: Icons.quiz_outlined,
        ),
        _DetailItem(
          title: 'Chat with Us',
          subtitle: 'Available 9 AM – 9 PM IST',
          icon: Icons.chat_bubble_outline_rounded,
          color: AppColors.info,
        ),
        _DetailItem(
          title: 'Call Support',
          subtitle: '+91-1800-LUXE-HAB',
          icon: Icons.phone_outlined,
          color: AppColors.success,
        ),
        _DetailItem(
          title: 'Email Us',
          subtitle: 'support@luxehabitat.in',
          icon: Icons.email_outlined,
        ),
        _DetailItem(
          title: 'Return & Refund Policy',
          subtitle: '30-day hassle-free returns',
          icon: Icons.assignment_return_outlined,
          color: AppColors.warning,
        ),
      ],
    );
  }
}
