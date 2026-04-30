import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';

class ItemRegistrationScreen extends StatefulWidget {
  const ItemRegistrationScreen({super.key});

  @override
  State<ItemRegistrationScreen> createState() => _ItemRegistrationScreenState();
}

class _ItemRegistrationScreenState extends State<ItemRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _startPriceCtrl = TextEditingController();
  final _instantPriceCtrl = TextEditingController();
  String _selectedCategory = '전자기기';
  bool _useInstantPrice = false;

  final _categories = ['전자기기', '의류·잡화', '뷰티·헬스', '취미·게임', '도서', '기타'];

  bool get _isRegistrationTime {
    final now = DateTime.now();
    return now.hour >= AppConstants.registrationStartHour &&
        now.hour < AppConstants.registrationEndHour;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _startPriceCtrl.dispose();
    _instantPriceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isRegistrationTime) {
      return _TimeGateScreen(onHome: () => context.go('/home'));
    }

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('물품 등록'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton(
              onPressed: _submit,
              child: const Text('완료',
                  style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 사진 영역
              _SectionLabel(label: '사진', required: false),
              SizedBox(
                height: 96,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _AddImageButton(onTap: () {}),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // 상품명
              _SectionLabel(label: '상품명'),
              TextFormField(
                controller: _titleCtrl,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: _inputDecoration('어떤 물건인가요?'),
                validator: (v) =>
                    v?.isEmpty == true ? '상품명을 입력해 주세요' : null,
              ),
              const SizedBox(height: 16),

              // 카테고리
              _SectionLabel(label: '카테고리'),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final selected = _categories[i] == _selectedCategory;
                    return GestureDetector(
                      onTap: () =>
                          setState(() => _selectedCategory = _categories[i]),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: selected
                              ? AppColors.primary
                              : AppColors.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: selected
                                ? AppColors.primary
                                : AppColors.border,
                          ),
                        ),
                        child: Text(_categories[i],
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: selected
                                  ? Colors.white
                                  : AppColors.textSecondary,
                            )),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),

              // 설명
              _SectionLabel(label: '상세 설명'),
              TextFormField(
                controller: _descCtrl,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: _inputDecoration('상품 상태, 구매 시기 등을 적어주세요'),
                maxLines: 5,
                validator: (v) =>
                    v?.isEmpty == true ? '설명을 입력해 주세요' : null,
              ),
              const SizedBox(height: 16),

              // 시작가
              _SectionLabel(label: '시작가'),
              TextFormField(
                controller: _startPriceCtrl,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration:
                    _inputDecoration('최소 1,000원').copyWith(suffixText: '원'),
                validator: (v) {
                  final price = int.tryParse(v ?? '');
                  if (price == null) return '금액을 입력해 주세요';
                  if (price < AppConstants.minStartPrice) {
                    return '최소 1,000원 이상 입력해 주세요';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 즉시 낙찰가 옵션
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _useInstantPrice
                        ? AppColors.orange.withValues(alpha: 0.5)
                        : AppColors.border,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            gradient: _useInstantPrice
                                ? AppColors.gradientOrange
                                : null,
                            color: _useInstantPrice
                                ? null
                                : AppColors.surfaceHigh,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.bolt_rounded,
                              color: Colors.white, size: 18),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('즉시 낙찰가',
                                style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary)),
                            Text('이 금액에 입찰하면 즉시 낙찰',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary)),
                          ],
                        ),
                        const Spacer(),
                        Switch.adaptive(
                          value: _useInstantPrice,
                          onChanged: (v) =>
                              setState(() => _useInstantPrice = v),
                          activeColor: AppColors.orange,
                        ),
                      ],
                    ),
                    if (_useInstantPrice) ...[
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _instantPriceCtrl,
                        keyboardType: TextInputType.number,
                        style:
                            const TextStyle(color: AppColors.textPrimary),
                        decoration: _inputDecoration('시작가보다 높게')
                            .copyWith(suffixText: '원'),
                        validator: (v) {
                          if (!_useInstantPrice) return null;
                          final price = int.tryParse(v ?? '');
                          if (price == null) return '금액을 입력해 주세요';
                          final start =
                              int.tryParse(_startPriceCtrl.text) ?? 0;
                          if (price <= start) return '시작가보다 높아야 합니다';
                          return null;
                        },
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // 등록 버튼
              GestureDetector(
                onTap: _submit,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 17),
                  decoration: BoxDecoration(
                    gradient: AppColors.gradientPrimary,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.4),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Text('오늘 경매에 등록하기',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.textTertiary),
      filled: true,
      fillColor: AppColors.surfaceHigh,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.live),
      ),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('물품이 등록됐습니다. 오늘 19시 경매를 기다려 주세요!'),
      ),
    );
    context.go('/home');
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  final bool required;
  const _SectionLabel({required this.label, this.required = true});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          if (required) ...[
            const SizedBox(width: 4),
            const Text('*',
                style:
                    TextStyle(color: AppColors.live, fontSize: 14)),
          ],
        ],
      ),
    );
  }
}

class _AddImageButton extends StatelessWidget {
  final VoidCallback onTap;
  const _AddImageButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 96, height: 96,
        margin: const EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          color: AppColors.surfaceHigh,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border, width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.add_photo_alternate_outlined,
                size: 28, color: AppColors.textTertiary),
            const SizedBox(height: 6),
            const Text('사진 추가',
                style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textTertiary,
                    fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}

class _TimeGateScreen extends StatelessWidget {
  final VoidCallback onHome;
  const _TimeGateScreen({required this.onHome});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 90, height: 90,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: const Icon(Icons.schedule_rounded,
                    size: 44, color: AppColors.primary),
              ),
              const SizedBox(height: 24),
              const Text('등록 가능 시간이 아닙니다',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary)),
              const SizedBox(height: 12),
              const Text('매일 12:00 ~ 18:00 에만 등록할 수 있어요',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: AppColors.textSecondary, height: 1.5)),
              const SizedBox(height: 32),
              GestureDetector(
                onTap: onHome,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      vertical: 15, horizontal: 32),
                  decoration: BoxDecoration(
                    gradient: AppColors.gradientPrimary,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Text('홈으로',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
