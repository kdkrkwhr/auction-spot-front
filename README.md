# auction-spot-front

옥션스팟의 **Flutter** 클라이언트입니다. 역할·기술 스택·폴더 관례는 [`../auction-spot-docs/skill_stack.md`](../auction-spot-docs/skill_stack.md), 전체 구조는 [`../auction-spot-docs/architecture.md`](../auction-spot-docs/architecture.md)를 기준으로 설명합니다.

## 관련 문서

| 문서 | 내용 |
|------|------|
| [architecture.md](../auction-spot-docs/architecture.md) | Flutter ↔ REST/STOMP/FCM, 서버·DB·Redis 역할 |
| [skill_stack.md](../auction-spot-docs/skill_stack.md) | 사용 패키지, `lib/` 구조 안내 |

## 기술 스택 (docs 기준)

| 역할 | 구현 |
|------|------|
| 상태 관리 | `flutter_riverpod` |
| HTTP | `dio` (+ 인터셉터로 JWT·refresh) |
| 라우팅 | `go_router` |
| WebSocket / STOMP | `stomp_dart_client`, `web_socket_channel` |
| 푸시 | `firebase_core`, `firebase_messaging` |
| 위치 | `geolocator` |
| 이미지 | `image_picker`, `cached_network_image` · 서버 업로드는 `dio` multipart |
| 보안 저장소 | `flutter_secure_storage` |
| 기타 | `intl` 등 |

## 데이터 흐름 (architecture.md 요약)

- **일반 API**: Flutter → REST(`/api/v1`) → 서버 → MySQL  
- **실시간 경매**: Flutter ↔ WebSocket(STOMP) ↔ 서버(Redis 등과 연계)  
- **이미지**: docs에는 S3(Presigned)로 기술되어 있으나, **현재 레포**는 **`POST /api/v1/storage/upload`로 서버에 업로드**하고, 응답 URL로 노출합니다.  
- **동네**: GPS 후 좌표는 온보딩·로그인 흐름에 맞게 서버 `PUT /users/me/location` 등으로 반영합니다.  
- **푸시**: FCM 수신 가능하도록 패키지 구성(app 초기화는 실행 환경에 맞게 구성)

## 디렉터리 구조 (요약)

```
lib/
├── main.dart
├── core/
│   ├── network/        # Dio 클라이언트, 예외 처리
│   ├── router/         # go_router
│   ├── storage/        # 토큰·온보딩 좌표 임시 저장 등
│   ├── constants/      # Base URL, WS URL, 업무 상수
│   └── sync/           # 로그인 후 좌표 동기화 등
├── features/
│   ├── auth/
│   ├── home/
│   ├── auction/        # REST + 라이브 STOMP 소비
│   ├── item/
│   ├── chat/
│   ├── report/
│   ├── mypage/
│   └── storage/        # 이미지 multipart 업로드 repository
└── shared/
```

자세한 feature 안내는 [skill_stack.md](../auction-spot-docs/skill_stack.md) 프론트엔드 절을 참고하세요.

## 네트워크 설정

[`lib/core/constants/app_constants.dart`](lib/core/constants/app_constants.dart):

- 기본 REST: `http://<호스트>:8080/api/v1`  
  - Android 에뮬레이터는 호스트를 `10.0.2.2`로 매핑  
  - Web/Desktop/iOS 시뮬레이터는 보통 `localhost`  
- WebSocket: `ws://<호스트>:8080/ws`

실기기에서는 PC의 LAN IP 또는 배포 도메인으로 바꿉니다.

## 실행

```bash
flutter pub get
flutter run
```

Firebase를 쓰는 빌드(Android/iOS)는 각 플랫폼에 맞게 `google-services.json` / `GoogleService-Info.plist` 및 `Firebase.initializeApp` 구성을 맞춥니다.

## 참고 문서 보강 시

추가 시나리오·화면 플로우는 [`user_flow.md`](../auction-spot-docs/user_flow.md) 등 같은 `auction-spot-docs` 폴더를 검토하면 됩니다.

## 라이선스

프로젝트 저장소 정책을 따릅니다.
