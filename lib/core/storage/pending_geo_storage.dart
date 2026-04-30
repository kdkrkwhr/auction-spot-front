import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// 온보딩에서 로그인 전까지 보관되는 GPS 좌표. 로그인 성공 후 [trySyncPendingLocation] 에서 업로드.
class PendingGeoStorage {
  PendingGeoStorage(this._storage);

  final FlutterSecureStorage _storage;

  static const _kLat = 'pending_geo_lat';
  static const _kLng = 'pending_geo_lng';

  Future<void> save(double lat, double lng) async {
    await Future.wait([
      _storage.write(key: _kLat, value: lat.toString()),
      _storage.write(key: _kLng, value: lng.toString()),
    ]);
  }

  Future<({double lat, double lng})?> readPair() async {
    final ls = await _storage.read(key: _kLat);
    final ln = await _storage.read(key: _kLng);
    if (ls == null || ln == null) return null;
    final lat = double.tryParse(ls);
    final lng = double.tryParse(ln);
    if (lat == null || lng == null) return null;
    return (lat: lat, lng: lng);
  }

  Future<void> clear() async {
    await Future.wait([
      _storage.delete(key: _kLat),
      _storage.delete(key: _kLng),
    ]);
  }
}
