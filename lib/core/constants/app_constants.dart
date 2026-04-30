class AppConstants {
  // API
  static const String baseUrl = 'https://api.auctionspot.co.kr/api/v1';
  static const String cdnBaseUrl = 'https://cdn.auctionspot.co.kr';
  static const String wsUrl = 'wss://api.auctionspot.co.kr/ws';

  // 경매 정책
  static const int registrationStartHour = 12;
  static const int registrationEndHour = 18;
  static const int auctionStartHour = 19;
  static const int auctionEndHour = 21;
  static const int maxItemsPerDay = 3;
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
