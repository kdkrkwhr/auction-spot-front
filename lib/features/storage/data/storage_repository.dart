import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http_parser/http_parser.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/providers/core_providers.dart';

String _mimeForUploadFilename(String name) {
  final lower = name.toLowerCase();
  if (lower.endsWith('.png')) return 'image/png';
  if (lower.endsWith('.webp')) return 'image/webp';
  if (lower.endsWith('.gif')) return 'image/gif';
  return 'image/jpeg';
}

class StorageRepository {
  StorageRepository(this._dio);

  final Dio _dio;

  /// multipart `file` 업로드 → 서버 저장 후 공개 접근 가능한 전체 이미지 URL.
  Future<String> uploadItemImage(List<int> bytes, String filename) async {
    try {
      final formData = FormData.fromMap({
        'file': MultipartFile.fromBytes(
          bytes,
          filename: filename,
          contentType: MediaType.parse(_mimeForUploadFilename(filename)),
        ),
      });
      final res = await _dio.post<Map<String, dynamic>>(
        '/storage/upload',
        data: formData,
      );
      final url = res.data?['url'] as String?;
      if (url == null || url.isEmpty) {
        throw const ApiException(
          code: 'STORAGE',
          message: '서버 응답에 이미지 URL 이 없습니다',
        );
      }
      return url;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}

final storageRepositoryProvider = Provider<StorageRepository>(
  (ref) => StorageRepository(ref.watch(dioProvider)),
);
