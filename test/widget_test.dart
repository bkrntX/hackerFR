import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_first_app/widgets/social_media_screen.dart';

void main() {
  testWidgets('Social media card displays its label', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SocialMediaCard(
            image: 'assets/images/icons8-google-48.png',
            label: 'Google',
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Google'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
  });
}