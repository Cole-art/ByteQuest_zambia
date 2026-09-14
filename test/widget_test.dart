// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:io';

import 'package:bytequest_zambia/data/progress_box.dart';
import 'package:bytequest_zambia/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

late Directory hiveTestDirectory;

void main() {
  setUpAll(() async {
    hiveTestDirectory = await Directory.systemTemp.createTemp('bytequest_hive_');
    await ProgressBox.init(directory: hiveTestDirectory.path);
  });

  tearDownAll(() async {
    await Hive.close();
    await hiveTestDirectory.delete(recursive: true);
  });

  testWidgets('App loads', (WidgetTester tester) async {
    await tester.pumpWidget(const ByteQuestApp());

    await tester.pumpAndSettle();

    expect(find.byType(ByteQuestApp), findsOneWidget);
    expect(find.text('Welcome back, Player.'), findsOneWidget);
    expect(find.text('Log in to ByteQuest'), findsOneWidget);
  });

  testWidgets('User can switch to sign up and continue', (WidgetTester tester) async {
    await tester.pumpWidget(const ByteQuestApp());

    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();

    expect(find.text('Create your player profile.'), findsOneWidget);
    expect(find.text('Player name'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Quest Player');
    await tester.enterText(find.byType(TextFormField).at(1), 'player@example.com');
    await tester.enterText(find.byType(TextFormField).at(2), 'quest123');
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back, Quest Player!'), findsOneWidget);
    expect(find.text('Programming'), findsOneWidget);
    expect(find.text('Math'), findsOneWidget);
    expect(find.text('Science'), findsNothing);
    expect(find.text('General'), findsNothing);
  });
}
