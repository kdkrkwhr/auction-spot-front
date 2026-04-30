import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../auth/presentation/provider/auth_providers.dart';
import '../provider/user_providers.dart';

class MyPageScreen extends ConsumerWidget {
  const MyPageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meAsync = ref.watch(meProvider);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(meProvider),
        child: CustomScrollView(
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
                        meAsync.when(
                          loading: () => const Padding(
                            padding: EdgeInsets.symmetric(vertical: 24),
                            child: Center(
                              child: CircularProgressIndicator(
                                  color: Colors.white),
                            ),
                          ),
                          error: (e, _) => Padding(
                            padding:
                                const EdgeInsets.symmetric(vertical: 12),
                            child: Text('내 정보를 불러오지 못했어요\n$e',
                                style: const TextStyle(
                                    color: Colors.white70)),
                          ),
                          data: (me) => Row(
                            children: [
                              Stack(
                                children: [
                                  Container(
                                    width: 68, height: 68,
                                    decoration: BoxDecoration(
                                      color: Colors.white
                                          .withValues(alpha: 0.2),
                                      borderRadius:
                                          BorderRadius.circular(22),
                                    ),
                                    child: Center(
                                      child: Text(
                                          me.nickname.isNotEmpty
                                              ? me.nickname[0]
                                              : '?',
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 26,
                                              fontWeight:
                                                  FontWeight.w900)),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(me.nickname,
                                        style: const TextStyle(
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
                                        Text(me.dongName ?? '동네 미인증',
                                            style: TextStyle(
                                                color: Colors.white
                                                    .withValues(
                                                        alpha: 0.7),
                                                fontSize: 13)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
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
                        onTap: () => _confirmLogout(context, ref),
                      ),
                    ]),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext context, WidgetRef ref) {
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
            onPressed: () async {
              Navigator.pop(context);
              await ref.read(authControllerProvider.notifier).logout();
              if (context.mounted) context.go('/login');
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
