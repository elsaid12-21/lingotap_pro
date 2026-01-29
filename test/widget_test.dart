// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:lingotap_pro/app.dart';

void main() {
  testWidgets('App loads and displays home screen',
      (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const LingoTapProApp());

    // Verify that the app title is displayed.
    expect(find.text('LingoTap Pro'), findsOneWidget);

    // Verify that the search button is present.
    expect(find.text('Search'), findsOneWidget);

    // Verify that the favorites button is present.
    expect(find.text('Favorites'), findsOneWidget);
  });
}
