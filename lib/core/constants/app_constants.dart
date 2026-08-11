import 'dart:io';
import 'package:flutter/foundation.dart';

class AppConstants {
  // API
  // Android 에뮬레이터는 호스트 PC 의 localhost 를 10.0.2.2 로 매핑한다.
  // Web/iOS/desktop 은 localhost 그대로 사용한다.
  static String get _apiHost {
    if (kIsWeb) return 'localhost';
    try {
      if (Platform.isAndroid) return '10.0.2.2';
    } catch (_) {}
    return 'localhost';
  }

  static String get baseUrl => 'http://$_apiHost:8080/api/v1';
  static String get wsUrl => 'ws://$_apiHost:8080/ws';
  static const String cdnBaseUrl = '';

  // 경매 정책
  static const int registrationStartHour = 12;
  static const int registrationEndHour = 18;
  static const int auctionStartHour = 19;
  static const int auctionEndHour = 21;
  static const int maxItemsPerDay = 24;
  static const int minStartPrice = 1000;
  static const int minBidUnit = 500;
  static const int auctionDurationSeconds = 300;   // 5분
  static const int extensionSeconds = 60;           // 1분 연장
  static const int chatOpenDelayMinutes = 10;
  static const int chatClosedHour = 21;             // 다음날 21시

  // 파일 업로드
  static const int maxFileSizeBytes = 5 * 1024 * 1024; // 5MB
  static const int maxItemImages = 5;

  // 토큰 저장 키
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
}
