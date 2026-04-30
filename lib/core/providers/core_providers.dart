import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../network/dio_client.dart';
import '../storage/pending_geo_storage.dart';
import '../storage/token_storage.dart';

final secureStorageProvider = Provider<FlutterSecureStorage>(
  (ref) => const FlutterSecureStorage(),
);

final tokenStorageProvider = Provider<TokenStorage>(
  (ref) => TokenStorage(ref.watch(secureStorageProvider)),
);

final pendingGeoStorageProvider = Provider<PendingGeoStorage>(
  (ref) => PendingGeoStorage(ref.watch(secureStorageProvider)),
);

final dioClientProvider = Provider<DioClient>(
  (ref) => DioClient(ref.watch(tokenStorageProvider)),
);

final dioProvider = Provider<Dio>(
  (ref) => ref.watch(dioClientProvider).dio,
);
