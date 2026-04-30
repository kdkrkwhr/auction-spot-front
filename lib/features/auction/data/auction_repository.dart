import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/providers/core_providers.dart';
import 'auction_models.dart';

class AuctionRepository {
  final Dio _dio;

  AuctionRepository(this._dio);

  Future<List<AuctionTodayRow>> today() async {
    try {
      final res = await _dio.get('/auctions/today');
      final data = res.data as Map<String, dynamic>;
      return ((data['auctions'] as List?) ?? const [])
          .map((e) => AuctionTodayRow.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<AuctionDetail> detail(int id) async {
    try {
      final res = await _dio.get('/auctions/$id');
      return AuctionDetail.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<List<BidRow>> bids(int id) async {
    try {
      final res = await _dio.get('/auctions/$id/bids');
      final data = res.data as Map<String, dynamic>;
      return ((data['bids'] as List?) ?? const [])
          .map((e) => BidRow.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<BidPlaceResult> placeBid({
    required int auctionId,
    required int price,
  }) async {
    try {
      final res = await _dio.post('/auctions/$auctionId/bids', data: {
        'price': price,
      });
      return BidPlaceResult.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<AuctionResult> result(int id) async {
    try {
      final res = await _dio.get('/auctions/$id/result');
      return AuctionResult.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}

final auctionRepositoryProvider = Provider<AuctionRepository>(
  (ref) => AuctionRepository(ref.watch(dioProvider)),
);
