import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../shared/mock/mock_data.dart';
import '../../../../core/constants/app_colors.dart';

class AuctionLiveScreen extends StatefulWidget {
  final int auctionId;
  const AuctionLiveScreen({super.key, required this.auctionId});

  @override
  State<AuctionLiveScreen> createState() => _AuctionLiveScreenState();
}

class _AuctionLiveScreenState extends State<AuctionLiveScreen>
    with TickerProviderStateMixin {
  final _formatter = NumberFormat('#,###');
  int _currentPrice = 340000;
  int _timeRemaining = 47;
  final int _totalTime = 60;
  bool _isExtended = true;
  final _bidCtrl = TextEditingController();

  late AnimationController _priceAnimCtrl;
  late Animation<double> _priceAnim;

  @override
  void initState() {
    super.initState();
    _bidCtrl.text = (_currentPrice + 500).toString();
    _priceAnimCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 400));
    _priceAnim =
        CurvedAnimation(parent: _priceAnimCtrl, curve: Curves.elasticOut);
    _startTimer();
  }

  void _startTimer() async {
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    if (_timeRemaining > 0) {
      setState(() => _timeRemaining--);
      _startTimer();
    }
  }

  @override
  void dispose() {
    _bidCtrl.dispose();
    _priceAnimCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = mockItems.first;
    final isUrgent = _timeRemaining <= 10;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 배경 이미지
          Positioned.fill(
            child: Image.network(
              item.images.first,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(color: const Color(0xFF0A0F1E)),
            ),
          ),

          // 그라디언트 오버레이
          Positioned.fill(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x44000000),
                    Color(0xBB000000),
                    Color(0xF0000000),
                  ],
                  stops: [0.1, 0.45, 1.0],
                ),
              ),
            ),
          ),

          // 콘텐츠
          SafeArea(
            child: Column(
              children: [
                // 앱바
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: Colors.white.withValues(alpha: 0.2)),
                          ),
                          child: const Icon(Icons.arrow_back_ios_new_rounded,
                              color: Colors.white, size: 18),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(item.title,
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 16),
                            overflow: TextOverflow.ellipsis),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.live,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.live.withValues(alpha: 0.5),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.circle, size: 7, color: Colors.white),
                            SizedBox(width: 5),
                            Text('LIVE',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 13)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // 메인 정보 영역
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 입찰 수 + 연장 배지
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.15)),
                            ),
                            child: Text('입찰 ${mockBids.length}회',
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 12)),
                          ),
                          if (_isExtended) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.orange.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: AppColors.orange
                                        .withValues(alpha: 0.4)),
                              ),
                              child: const Text('⚡ 1분 연장 중',
                                  style: TextStyle(
                                      color: AppColors.orange,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 12),

                      // 현재가
                      const Text('현재가',
                          style: TextStyle(
                              color: Colors.white54, fontSize: 14)),
                      const SizedBox(height: 4),
                      ScaleTransition(
                        scale: _priceAnim,
                        child: Text(
                          '${_formatter.format(_currentPrice)}원',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // 최근 입찰 내역
                      ...mockBids.take(3).map((bid) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              children: [
                                Container(
                                  width: 28, height: 28,
                                  decoration: BoxDecoration(
                                    gradient: AppColors.gradientPrimary,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: Text(bid.bidderNickname[0],
                                        style: const TextStyle(
                                            fontSize: 11,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w700)),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(bid.bidderNickname,
                                    style: const TextStyle(
                                        color: Colors.white60,
                                        fontSize: 13)),
                                const Spacer(),
                                Text('${_formatter.format(bid.price)}원',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700)),
                              ],
                            ),
                          )),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),

                // 타이머 + 입찰 바
                _BidBar(
                  currentPrice: _currentPrice,
                  instantPrice: item.instantPrice,
                  timeRemaining: _timeRemaining,
                  totalTime: _totalTime,
                  isUrgent: isUrgent,
                  formatter: _formatter,
                  controller: _bidCtrl,
                  onBid: _onBid,
                  onInstantBid:
                      item.instantPrice != null ? _onInstantBid : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _onBid() {
    final price =
        int.tryParse(_bidCtrl.text.replaceAll(',', ''));
    if (price == null || price <= _currentPrice) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('현재가보다 높은 금액을 입력해 주세요'),
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: AppColors.surfaceHigh,
        ),
      );
      return;
    }
    setState(() {
      _currentPrice = price;
      _timeRemaining = 60;
      _isExtended = true;
      _bidCtrl.text = (price + 500).toString();
    });
    _priceAnimCtrl.forward(from: 0);
  }

  void _onInstantBid() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _InstantBidSheet(
        instantPrice: mockItems.first.instantPrice!,
        formatter: _formatter,
        onConfirm: () => Navigator.pop(context),
      ),
    );
  }
}

class _BidBar extends StatelessWidget {
  final int currentPrice;
  final int? instantPrice;
  final int timeRemaining;
  final int totalTime;
  final bool isUrgent;
  final NumberFormat formatter;
  final TextEditingController controller;
  final VoidCallback onBid;
  final VoidCallback? onInstantBid;

  const _BidBar({
    required this.currentPrice,
    required this.instantPrice,
    required this.timeRemaining,
    required this.totalTime,
    required this.isUrgent,
    required this.formatter,
    required this.controller,
    required this.onBid,
    this.onInstantBid,
  });

  @override
  Widget build(BuildContext context) {
    final progress = timeRemaining / totalTime;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xDD1E293B),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isUrgent
              ? AppColors.live.withValues(alpha: 0.6)
              : Colors.white.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              SizedBox(
                width: 44, height: 44,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: progress,
                      backgroundColor: Colors.white.withValues(alpha: 0.1),
                      color: isUrgent ? AppColors.live : AppColors.primary,
                      strokeWidth: 3,
                    ),
                    Center(
                      child: Text(
                        '$timeRemaining',
                        style: TextStyle(
                          color: isUrgent ? AppColors.live : Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w700),
                  decoration: InputDecoration(
                    suffixText: '원',
                    suffixStyle:
                        const TextStyle(color: Colors.white54),
                    filled: true,
                    fillColor: Colors.white.withValues(alpha: 0.08),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: onBid,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(72, 48),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  padding: EdgeInsets.zero,
                ),
                child: const Text('입찰',
                    style: TextStyle(fontWeight: FontWeight.w800)),
              ),
            ],
          ),

          if (onInstantBid != null) ...[
            const SizedBox(height: 10),
            GestureDetector(
              onTap: onInstantBid,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 13),
                decoration: BoxDecoration(
                  gradient: AppColors.gradientOrange,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.orange.withValues(alpha: 0.35),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.bolt_rounded,
                        color: Colors.white, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      '즉시 낙찰  ${formatter.format(instantPrice)}원',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _InstantBidSheet extends StatelessWidget {
  final int instantPrice;
  final NumberFormat formatter;
  final VoidCallback onConfirm;

  const _InstantBidSheet({
    required this.instantPrice,
    required this.formatter,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52, height: 52,
            decoration: BoxDecoration(
              gradient: AppColors.gradientOrange,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 16),
          const Text('즉시 낙찰',
              style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(
            '${formatter.format(instantPrice)}원으로\n즉시 낙찰하시겠습니까?',
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: AppColors.textSecondary, fontSize: 15, height: 1.5),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textSecondary,
                    side: const BorderSide(color: AppColors.border),
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('취소'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: onConfirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orange,
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('낙찰하기',
                      style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
