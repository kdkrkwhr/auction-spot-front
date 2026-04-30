import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/providers/core_providers.dart';
import 'report_models.dart';

class ReportRepository {
  final Dio _dio;

  ReportRepository(this._dio);

  Future<ReportCreated> create({
    required int targetUserId,
    int? auctionId,
    required ReportReason reason,
    String? detail,
  }) async {
    try {
      final res = await _dio.post('/reports', data: {
        'targetUserId': targetUserId,
        if (auctionId != null) 'auctionId': auctionId,
        'reason': reason.code,
        if (detail != null && detail.isNotEmpty) 'detail': detail,
      });
      return ReportCreated.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<List<ReportRow>> mine() async {
    try {
      final res = await _dio.get('/reports/my');
      final data = res.data as Map<String, dynamic>;
      return ((data['reports'] as List?) ?? const [])
          .map((e) => ReportRow.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}

final reportRepositoryProvider = Provider<ReportRepository>(
  (ref) => ReportRepository(ref.watch(dioProvider)),
);
