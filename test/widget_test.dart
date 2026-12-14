// This is a basic Flutter widget test for the TikTok clone app.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_first_app/main.dart';

void main() {
  testWidgets('TikTok app loads with bottom navigation', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TikTokApp());

    // Verify that the bottom navigation bar exists.
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    // Verify that the video feed page is the default tab.
    expect(find.byType(VideoFeedPage), findsOneWidget);
  });


}
