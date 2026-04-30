import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/presentation/screen/splash_screen.dart';
import '../../features/auth/presentation/screen/onboarding_screen.dart';
import '../../features/auth/presentation/screen/login_screen.dart';
import '../../features/home/presentation/screen/home_screen.dart';
import '../../features/auction/presentation/screen/auction_live_screen.dart';
import '../../features/item/presentation/screen/item_detail_screen.dart';
import '../../features/item/presentation/screen/item_registration_screen.dart';
import '../../features/chat/presentation/screen/chat_list_screen.dart';
import '../../features/chat/presentation/screen/chat_room_screen.dart';
import '../../features/mypage/presentation/screen/mypage_screen.dart';
import '../../shared/widgets/main_shell.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (_, __) => const LoginScreen(),
      ),
      ShellRoute(
        builder: (_, __, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: '/home',
            builder: (_, __) => const HomeScreen(),
          ),
          GoRoute(
            path: '/item/new',
            builder: (_, __) => const ItemRegistrationScreen(),
          ),
          GoRoute(
            path: '/chat',
            builder: (_, __) => const ChatListScreen(),
          ),
          GoRoute(
            path: '/mypage',
            builder: (_, __) => const MyPageScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/item/:itemId',
        builder: (_, state) => ItemDetailScreen(
          itemId: int.parse(state.pathParameters['itemId']!),
        ),
      ),
      GoRoute(
        path: '/auction/:auctionId',
        builder: (_, state) => AuctionLiveScreen(
          auctionId: int.parse(state.pathParameters['auctionId']!),
        ),
      ),
      GoRoute(
        path: '/chat/:roomId',
        builder: (_, state) => ChatRoomScreen(
          roomId: int.parse(state.pathParameters['roomId']!),
        ),
      ),
    ],
  );
});
