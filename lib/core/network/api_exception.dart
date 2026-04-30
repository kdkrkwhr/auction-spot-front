import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String code;
  final String message;
  final int? statusCode;

  const ApiException({
    required this.code,
    required this.message,
    this.statusCode,
  });

  factory ApiException.fromDio(DioException e) {
    final res = e.response;
    if (res != null && res.data is Map) {
      final data = res.data as Map;
      return ApiException(
        code: (data['code'] as String?) ?? 'UNKNOWN',
        message: (data['message'] as String?) ?? '오류가 발생했습니다',
        statusCode: res.statusCode,
      );
    }
    return ApiException(
      code: 'NETWORK_ERROR',
      message: e.message ?? '네트워크 오류가 발생했습니다',
      statusCode: res?.statusCode,
    );
  }

  @override
  String toString() => '[$code] $message';
}
