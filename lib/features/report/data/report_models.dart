enum ReportReason {
  noShow('no_show', '거래 불발 (연락 두절)'),
  fakeItem('fake_item', '허위 매물'),
  inappropriateChat('inappropriate_chat', '부적절한 채팅'),
  other('other', '기타');

  final String code;
  final String label;
  const ReportReason(this.code, this.label);

  static ReportReason fromCode(String code) =>
      ReportReason.values.firstWhere(
        (e) => e.code == code,
        orElse: () => ReportReason.other,
      );
}

class ReportCreated {
  final int reportId;
  final String status;

  const ReportCreated({required this.reportId, required this.status});

  factory ReportCreated.fromJson(Map<String, dynamic> json) => ReportCreated(
        reportId: (json['reportId'] as num).toInt(),
        status: json['status'] as String? ?? 'pending',
      );
}

class ReportRow {
  final int id;
  final ReportReason reason;
  final String status;
  final DateTime createdAt;

  const ReportRow({
    required this.id,
    required this.reason,
    required this.status,
    required this.createdAt,
  });

  factory ReportRow.fromJson(Map<String, dynamic> json) => ReportRow(
        id: (json['id'] as num).toInt(),
        reason: ReportReason.fromCode(json['reason'] as String? ?? 'other'),
        status: json['status'] as String? ?? 'pending',
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
      );
}
