import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/core_providers.dart';
import '../../features/mypage/data/user_repository.dart';
import '../../features/mypage/presentation/provider/user_providers.dart';

/// 온보딩에서 저장한 좌표를 로그인/가입 후 서버 [PUT /users/me/location] 로 반영한다.
Future<void> trySyncPendingLocation(WidgetRef ref) async {
  final pendingGeo = ref.read(pendingGeoStorageProvider);
  final pair = await pendingGeo.readPair();
  if (pair == null) return;
  try {
    await ref.read(userRepositoryProvider).updateLocation(lat: pair.lat, lng: pair.lng);
    await pendingGeo.clear();
    ref.invalidate(meProvider);
  } catch (_) {
    // 로그인은 유지하고, 동네 설정은 사용자가 재시도 가능
  }
}
