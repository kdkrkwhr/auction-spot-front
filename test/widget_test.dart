import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:auction_spot/main.dart';

void main() {
  testWidgets('App boots without exceptions', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: AuctionSpotApp()),
    );
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
