import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';

class MyPageScreen extends StatelessWidget {
  const MyPageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                gradient: AppColors.gradientPrimary,
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(28)),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
                  child: Column(
                    children: [
                      const Row(
                        children: [
                          Text('마이페이지',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800)),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // 프로필
                      Row(
                        children: [
                          Stack(
                            children: [
                              Container(
                                width: 68, height: 68,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(22),
                                ),
                                child: const Center(
                                  child: Text('서',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 26,
                                          fontWeight: FontWeight.w900)),
                                ),
                              ),
                              Positioned(
                                bottom: 0, right: 0,
                                child: Container(
                                  width: 24, height: 24,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: AppColors.primary,
                                        width: 1.5),
                                  ),
                                  child: const Icon(Icons.edit_rounded,
                                      size: 12, color: AppColors.primary),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('서초동러버',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w800)),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(Icons.location_on_rounded,
                                        size: 14,
                                        color: Colors.white
                                            .withValues(alpha: 0.7)),
                                    const SizedBox(width: 3),
                                    Text('서초동',
                                        style: TextStyle(
                                            color: Colors.white
                                                .withValues(alpha: 0.7),
                                            fontSize: 13)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    color: Colors.white
                                        .withValues(alpha: 0.25)),
                              ),
                              child: const Text('편집',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600)),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // 통계
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.13),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.15)),
                        ),
                        child: const Row(
                          children: [
                            _StatItem(value: '12', label: '등록'),
                            _StatDivider(),
                            _StatItem(value: '7', label: '입찰'),
                            _StatDivider(),
                            _StatItem(value: '3', label: '낙찰'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 메뉴 섹션
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionHeader(label: '거래 내역'),
                  _MenuCard(items: [
                    _MenuItemData(
                      icon: Icons.inventory_2_outlined,
                      iconColor: AppColors.primary,
                      bgColor: AppColors.primaryLight,
                      title: '내 등록 물품',
                      onTap: () {},
                    ),
                    _MenuItemData(
                      icon: Icons.gavel_rounded,
                      iconColor: AppColors.success,
                      bgColor: AppColors.successLight,
                      title: '내 입찰 내역',
                      onTap: () {},
                    ),
                    _MenuItemData(
                      icon: Icons.emoji_events_rounded,
                      iconColor: AppColors.orange,
                      bgColor: AppColors.orangeLight,
                      title: '내 낙찰 내역',
                      onTap: () {},
                    ),
                  ]),
                  const SizedBox(height: 16),
                  _SectionHeader(label: '기타'),
                  _MenuCard(items: [
                    _MenuItemData(
                      icon: Icons.flag_outlined,
                      iconColor: AppColors.textSecondary,
                      bgColor: AppColors.surfaceHigh,
                      title: '신고 내역',
                      onTap: () {},
                    ),
                    _MenuItemData(
                      icon: Icons.location_on_outlined,
                      iconColor: AppColors.textSecondary,
                      bgColor: AppColors.surfaceHigh,
                      title: '동네 재인증',
                      onTap: () => context.push('/onboarding'),
                    ),
                  ]),
                  const SizedBox(height: 16),
                  _MenuCard(items: [
                    _MenuItemData(
                      icon: Icons.logout_rounded,
                      iconColor: AppColors.live,
                      bgColor: AppColors.liveLight,
                      title: '로그아웃',
                      titleColor: AppColors.live,
                      onTap: () => _confirmLogout(context),
                    ),
                  ]),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('로그아웃',
            style: TextStyle(fontWeight: FontWeight.w800)),
        content: const Text('정말 로그아웃 하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소',
                style: TextStyle(color: AppColors.textSecondary)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.go('/login');
            },
            child: const Text('로그아웃',
                style: TextStyle(
                    color: AppColors.live, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900)),
          const SizedBox(height: 2),
          Text(label,
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.65),
                  fontSize: 12)),
        ],
      ),
    );
  }
}

class _StatDivider extends StatelessWidget {
  const _StatDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 1,
        height: 32,
        color: Colors.white.withValues(alpha: 0.2));
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;
  const _SectionHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 10),
      child: Text(label,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textTertiary,
              letterSpacing: 0.5)),
    );
  }
}

class _MenuItemData {
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final String title;
  final Color? titleColor;
  final VoidCallback onTap;

  const _MenuItemData({
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.title,
    this.titleColor,
    required this.onTap,
  });
}

class _MenuCard extends StatelessWidget {
  final List<_MenuItemData> items;
  const _MenuCard({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: List.generate(items.length, (i) {
          final item = items[i];
          final isLast = i == items.length - 1;
          return Column(
            children: [
              InkWell(
                onTap: item.onTap,
                borderRadius: BorderRadius.vertical(
                  top: i == 0 ? const Radius.circular(20) : Radius.zero,
                  bottom: isLast
                      ? const Radius.circular(20)
                      : Radius.zero,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  child: Row(
                    children: [
                      Container(
                        width: 38, height: 38,
                        decoration: BoxDecoration(
                          color: item.bgColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(item.icon,
                            color: item.iconColor, size: 19),
                      ),
                      const SizedBox(width: 14),
                      Text(item.title,
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: item.titleColor ??
                                  AppColors.textPrimary)),
                      const Spacer(),
                      const Icon(Icons.chevron_right_rounded,
                          color: AppColors.textTertiary, size: 20),
                    ],
                  ),
                ),
              ),
              if (!isLast)
                const Divider(height: 1, indent: 68),
            ],
          );
        }),
      ),
    );
  }
}
