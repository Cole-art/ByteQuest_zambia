import 'dart:io';
import 'dart:math';

import 'package:bytequest_zambia/data/progress_box.dart';
import 'package:bytequest_zambia/main.dart';
import 'package:bytequest_zambia/features/quiz/controllers/quiz_controller.dart';
import 'package:bytequest_zambia/features/quiz/data/question_bank.dart';
import 'package:bytequest_zambia/features/quiz/models/question.dart';
import 'package:bytequest_zambia/features/quiz/models/quiz_level.dart';
import 'package:bytequest_zambia/features/teacher/teacher_dashboard_page.dart';
import 'package:bytequest_zambia/models/player_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

late Directory hiveTestDirectory;

void main() {
  setUpAll(() async {
    hiveTestDirectory = await Directory.systemTemp.createTemp(
      'bytequest_hive_',
    );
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

  testWidgets('User can switch to sign up', (WidgetTester tester) async {
    await tester.pumpWidget(const ByteQuestApp());

    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();

    expect(find.text('Create your player profile.'), findsOneWidget);
    expect(find.text('Full Name'), findsOneWidget);
  });

  test('1 & 2. New registrations automatically receive player role and existing default to player', () async {
    await ProgressBox.signUp(
      name: 'Standard Registrant',
      email: 'new_student@school.zm',
      password: 'password123',
    );

    expect(ProgressBox.currentPlayer?.role, 'player');
    expect(ProgressBox.currentPlayer?.isAdmin, isFalse);
    expect(ProgressBox.isAdmin, isFalse);

    // Existing record without role defaults to player
    const legacyModel = PlayerModel(name: 'Legacy', email: 'legacy_user@school.zm');
    expect(legacyModel.role, 'player');
    expect(legacyModel.isAdmin, isFalse);
  });

  test('3. Authorized emails receive admin role via dev authorization', () async {
    await ProgressBox.signUp(
      name: 'Future Admin',
      email: 'authorized_teacher@school.zm',
      password: 'password123',
    );
    expect(ProgressBox.currentPlayer?.isAdmin, isFalse);

    // Development authorization method
    await ProgressBox.grantAdminRole('authorized_teacher@school.zm');
    expect(ProgressBox.currentPlayer?.role, 'admin');
    expect(ProgressBox.currentPlayer?.isAdmin, isTrue);
    expect(ProgressBox.isAdmin, isTrue);
  });

  test('6, 7 & 12. Players see only own results; non-admins blocked from all results', () async {
    await ProgressBox.signUp(
      name: 'Player One',
      email: 'player1@school.zm',
      password: 'password123',
    );
    await ProgressBox.recordQuiz(
      score: 4,
      totalQuestions: 5,
      completedLevel: 1,
      passed: true,
      category: 'Digital Literacy',
    );

    final p1Results = ProgressBox.getResultsForCurrentPlayer();
    expect(p1Results.length, 1);
    expect(p1Results.first.playerId, 'player1@school.zm');

    // Attempting to retrieve all results as a player throws AuthException
    expect(
      () => ProgressBox.getAllQuizResults(),
      throwsA(isA<AuthException>()),
    );

    await ProgressBox.logout();

    // Register second player
    await ProgressBox.signUp(
      name: 'Player Two',
      email: 'player2@school.zm',
      password: 'password123',
    );
    await ProgressBox.recordQuiz(
      score: 5,
      totalQuestions: 5,
      completedLevel: 1,
      passed: true,
      category: 'Hardware & Software',
    );

    final p2Results = ProgressBox.getResultsForCurrentPlayer();
    expect(p2Results.length, 1);
    expect(p2Results.first.playerId, 'player2@school.zm');
  });

  test('8 & 9. Admin dashboard retrieves all results and quiz completion saves discrete result', () async {
    await ProgressBox.grantAdminRole('admin_dev@school.zm');
    await ProgressBox.signUp(
      name: 'Admin Dev',
      email: 'admin_dev@school.zm',
      password: 'adminpass123',
    );

    expect(ProgressBox.isAdmin, isTrue);
    final allResults = ProgressBox.getAllQuizResults();
    expect(allResults.length, greaterThanOrEqualTo(2));
    expect(allResults.any((r) => r.playerId == 'player1@school.zm'), isTrue);
    expect(allResults.any((r) => r.playerId == 'player2@school.zm'), isTrue);
  });

  testWidgets('Teacher dashboard shows saved learner progress for admin', (
    WidgetTester tester,
  ) async {
    await tester.runAsync(() async {
      await ProgressBox.grantAdminRole('admin_test@example.com');
      await ProgressBox.signUp(
        name: 'Admin Test',
        email: 'admin_test@example.com',
        password: 'adminpass123',
      );
      await ProgressBox.signUp(
        name: 'Monitoring Student',
        email: 'monitoring@example.com',
        password: 'studentpass123',
      );
      await ProgressBox.recordQuiz(
        score: 2,
        totalQuestions: 4,
        completedLevel: 1,
        passed: true,
        category: 'Digital Literacy',
      );
      await ProgressBox.quickSwitchPlayer('admin_test@example.com');
    });
    await tester.pumpWidget(
      const MaterialApp(home: TeacherDashboardPage()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Teacher / Admin Dashboard'), findsOneWidget);
    expect(find.text('Monitoring Student'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);
  });

  test('Player progress and quiz result persist across re-initialization', () async {
    await ProgressBox.signUp(
      name: 'Shawa Student',
      email: 'shawa_persistence@email.com',
      password: 'shawapassword123',
    );
    await ProgressBox.recordQuiz(
      score: 9,
      totalQuestions: 10,
      completedLevel: 1,
      passed: true,
      category: 'Digital Literacy',
    );

    expect(ProgressBox.currentPlayer?.xp, 900);
    expect(ProgressBox.currentPlayer?.unlockedQuizLevel, 2);

    // Re-init ProgressBox to simulate app restart/re-open
    await ProgressBox.init(directory: hiveTestDirectory.path);

    expect(ProgressBox.isAuthenticated, isTrue);
    expect(ProgressBox.currentPlayer?.email, 'shawa_persistence@email.com');
    expect(ProgressBox.currentPlayer?.xp, 900);
    expect(ProgressBox.currentPlayer?.unlockedQuizLevel, 2);

    final results = ProgressBox.getResultsForCurrentPlayer();
    expect(results.length, 1);
    expect(results.first.score, 9);
    expect(results.first.scorePercent, 90);
  });

  test('Levels return only their difficulty band and do not exceed quiz size', () {
    for (final level in QuizLevel.all) {
      final questions = QuestionBank.questionsForLevel(
        'Math',
        level,
        random: Random(level.number),
      );
      expect(questions, isNotEmpty);
      expect(questions.length, lessThanOrEqualTo(level.questionCount));
      expect(
        questions.every(
          (question) => question.difficulty == level.difficulty,
        ),
        isTrue,
      );
    }
  });

  test('Shuffling keeps the answer tied to its option and isolates attempts', () {
    const source = [
      Question(
        questionText: 'Which is correct?',
        options: ['wrong A', 'correct', 'wrong B', 'wrong C'],
        correctIndex: 1,
        category: 'Test',
      ),
      Question(
        questionText: 'Second question?',
        options: ['yes', 'no'],
        correctIndex: 0,
        category: 'Test',
      ),
    ];
    final firstAttempt = QuizController(source, random: Random(14));
    final secondAttempt = QuizController(source, random: Random(91));

    expect(
      firstAttempt.questions.map((q) => q.questionText).toList(),
      isNot(secondAttempt.questions.map((q) => q.questionText).toList()),
    );
    final answer = firstAttempt.questions.first;
    expect(
      answer.options[answer.correctIndex],
      answer.questionText == 'Which is correct?' ? 'correct' : 'yes',
    );
    firstAttempt.answer(answer.correctIndex);
    firstAttempt.answer((answer.correctIndex + 1) % answer.options.length);
    expect(firstAttempt.score, 1);
  });
}
