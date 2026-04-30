import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/providers/core_providers.dart';
import 'user_models.dart';

class UserRepository {
  final Dio _dio;

  UserRepository(this._dio);

  Future<UserMe> getMe() async {
    try {
      final res = await _dio.get('/users/me');
      return UserMe.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<UserMe> updateMe({String? nickname, String? profileImage}) async {
    try {
      final res = await _dio.put('/users/me', data: {
        if (nickname != null) 'nickname': nickname,
        if (profileImage != null) 'profileImage': profileImage,
      });
      return UserMe.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<LocationUpdate> updateLocation({
    required double lat,
    required double lng,
  }) async {
    try {
      final res = await _dio.put('/users/me/location', data: {
        'lat': lat,
        'lng': lng,
      });
      return LocationUpdate.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}

final userRepositoryProvider = Provider<UserRepository>(
  (ref) => UserRepository(ref.watch(dioProvider)),
);
