import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/providers/core_providers.dart';
import 'item_models.dart';

class ItemRepository {
  final Dio _dio;

  ItemRepository(this._dio);

  Future<ItemListPage> listNeighborhood({
    DateTime? date,
    int? categoryId,
    int page = 1,
    int size = 20,
  }) async {
    try {
      final res = await _dio.get('/items', queryParameters: {
        if (date != null) 'date': DateFormat('yyyy-MM-dd').format(date),
        if (categoryId != null) 'categoryId': categoryId,
        'page': page,
        'size': size,
      });
      return ItemListPage.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<ItemListPage> listMine({int page = 1, int size = 20}) async {
    try {
      final res = await _dio.get('/items/my', queryParameters: {
        'page': page,
        'size': size,
      });
      return ItemListPage.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<ItemDetail> detail(int id) async {
    try {
      final res = await _dio.get('/items/$id');
      return ItemDetail.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<ItemCreated> create({
    required String title,
    required String description,
    required List<String> images,
    required int categoryId,
    required int startPrice,
    int? instantPrice,
  }) async {
    try {
      final res = await _dio.post('/items', data: {
        'title': title,
        'description': description,
        'images': images,
        'categoryId': categoryId,
        'startPrice': startPrice,
        'instantPrice': instantPrice,
      });
      return ItemCreated.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<void> delete(int id) async {
    try {
      await _dio.delete('/items/$id');
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}

final itemRepositoryProvider = Provider<ItemRepository>(
  (ref) => ItemRepository(ref.watch(dioProvider)),
);
