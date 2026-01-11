import 'package:balance_pro/core/services/widgets/custom_card.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/theme_x.dart'; // ✅ context.c
import 'package:balance_pro/core/localization/string_x.dart'; // ✅ context.s

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int _selectedTab = 0;

  final List<_NotificationItem> _items = [
    _NotificationItem(
      id: '1',
      icon: Icons.percent_rounded,
      tone: _NotificationTone.warning,
      title: 'Cashback 50%',
      subtitle: 'Get 50% cashback for the next top up.',
      time: 'TODAY · 09:20 AM',
      tag: 'Promo',
    ),
    _NotificationItem(
      id: '2',
      icon: Icons.wallet_rounded,
      tone: _NotificationTone.success,
      title: 'Daily Cashback',
      subtitle: 'Your last purchase got daily cashback reward.',
      time: 'TODAY · 08:00 AM',
      tag: 'Promo',
      isRead: true,
    ),
    _NotificationItem(
      id: '3',
      icon: Icons.discount_rounded,
      tone: _NotificationTone.info,
      title: 'Use BLCK10 Promo Code',
      subtitle: 'Get extra 10% OFF for your next payment.',
      time: 'TODAY · 03:40 PM',
      tag: 'Promo',
    ),
    _NotificationItem(
      id: '4',
      icon: Icons.shopping_bag_rounded,
      tone: _NotificationTone.pink,
      title: 'Cyber Monday Deal',
      subtitle: 'Big deals are waiting for you, don\'t miss out.',
      time: 'TODAY · 10:39 AM',
      tag: 'Promo',
    ),
    _NotificationItem(
      id: '5',
      icon: Icons.credit_card_rounded,
      tone: _NotificationTone.orange,
      title: 'Credit Card Connected',
      subtitle: 'Your card has been successfully linked with Dinvest.',
      time: 'YESTERDAY · 09:22 AM',
      tag: 'System',
      isRead: true,
    ),
    _NotificationItem(
      id: '6',
      icon: Icons.person_add_alt_1_rounded,
      tone: _NotificationTone.purple,
      title: 'Account Setup Successful!',
      subtitle:
          'Your account is ready, you are all set to start using our services.',
      time: 'YESTERDAY · 03:12 PM',
      tag: 'System',
    ),
  ];

  void _markAllAsRead() {
    setState(() {
      for (final n in _items) {
        n.isRead = true;
      }
    });
  }

  List<_NotificationItem> get _filteredItems {
    if (_selectedTab == 1) {
      return _items.where((n) => n.tag == 'Promo').toList();
    }
    if (_selectedTab == 2) {
      return _items.where((n) => n.tag == 'System').toList();
    }
    return _items;
  }

  void _onDeleteNotification(_NotificationItem item) {
    final s = context.s;

    setState(() => _items.removeWhere((n) => n.id == item.id));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${s.tr('notif_deleted')}: "${item.title}"'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final s = context.s;

    final visibleItems = _filteredItems;

    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      if (Navigator.of(context).canPop()) {
                        Navigator.of(context).pop();
                      }
                    },
                    icon: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: c.icon,
                      size: 18,
                    ),
                  ),
                  Text(
                    s.tr('notifications'),
                    style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextButton(
                    onPressed: _markAllAsRead,
                    child: Text(
                      s.tr('mark_as_read'),
                      style: TextStyle(color: c.textSecondary, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                  border: Border.all(color: c.border),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _buildFilterChip(s.tr('all'), 0),
                        _buildFilterChip(s.tr('promo'), 1),
                        _buildFilterChip(s.tr('system'), 2),
                      ],
                    ),
                    const SizedBox(height: 16),

                    Expanded(
                      child: visibleItems.isEmpty
                          ? Center(
                              child: Text(
                                s.tr('no_notifications'),
                                style: TextStyle(
                                  color: c.textSecondary,
                                  fontSize: 13,
                                ),
                              ),
                            )
                          : ListView.separated(
                              itemCount: visibleItems.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                final item = visibleItems[index];
                                final toneColor = _toneColor(
                                  context,
                                  item.tone,
                                );

                                return Dismissible(
                                  key: ValueKey(item.id),
                                  direction: DismissDirection.endToStart,
                                  background: Container(
                                    alignment: Alignment.centerRight,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    decoration: BoxDecoration(
                                      color: c.error.withOpacity(0.9),
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    child: Icon(
                                      Icons.delete_outline,
                                      color: c.textPrimary,
                                    ),
                                  ),
                                  onDismissed: (_) =>
                                      _onDeleteNotification(item),

                                  child: NotificationCard(
                                    icon: item.icon,
                                    iconBgColor: toneColor.withOpacity(0.18),
                                    title: item.title, // (محتوى ديمو)
                                    subtitle: item.subtitle, // (محتوى ديمو)
                                    time: item.time, // (محتوى ديمو)
                                    tag: item.tag == 'Promo'
                                        ? s.tr('promo')
                                        : item.tag == 'System'
                                            ? s.tr('system')
                                            : (item.tag ?? ''),
                                    isRead: item.isRead,
                                    onTap: () {
                                      setState(() => item.isRead = !item.isRead);
                                    },
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ====== Tabs (Chip) ======
  Widget _buildFilterChip(String label, int index) {
    final c = context.c;
    final selected = _selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selected ? c.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? c.primary : c.border,
              width: 1,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: selected ? Colors.white : c.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Color _toneColor(BuildContext context, _NotificationTone tone) {
    final c = context.c;
    switch (tone) {
      case _NotificationTone.success:
        return c.success;
      case _NotificationTone.warning:
        return const Color(0xFFF2C94C);
      case _NotificationTone.info:
        return const Color(0xFF56CCF2);
      case _NotificationTone.pink:
        return const Color(0xFFEB5757);
      case _NotificationTone.orange:
        return const Color(0xFFF2994A);
      case _NotificationTone.purple:
        return c.secondary;
    }
  }
}

enum _NotificationTone { success, warning, info, pink, orange, purple }

class _NotificationItem {
  final String id;
  final IconData icon;
  final _NotificationTone tone;
  final String title;
  final String subtitle;
  final String time;
  final String? tag;
  bool isRead;

  _NotificationItem({
    required this.id,
    required this.icon,
    required this.tone,
    required this.title,
    required this.subtitle,
    required this.time,
    this.tag,
    this.isRead = false,
  });
}
