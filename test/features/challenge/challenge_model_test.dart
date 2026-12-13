import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:wonderwall/features/challenge/challenge_model.dart';

void main() {
  late ChallengeModel model;

  setUp(() {
    model = ChallengeModel(random: Random(42));
  });

  tearDown(() => model.dispose());

  test('Game starts with five questions', () {
    expect(model.total, 5);
    expect(model.score, 0);
  });

  test('Four unique options', () {
    expect(model.current.options.toSet().length, 4);
    expect(model.current.options, contains(model.current.correctAnswer));
  });

  test('Correct answer increases score', () {
    model.answer(model.current.correctAnswer);
    expect(model.score, 1);
  });

  test('Double answer is ignored', () {
    final answer = model.current.correctAnswer;
    model.answer(answer);
    model.answer(answer);
    expect(model.score, 1);
  });

  test('Cannot skip unanswered question', () {
    model.next();
    expect(model.questionNumber, 1);
  });

  test('Game finishes after five answers', () {
    for (var i = 0; i < 5; i++) {
      model.answer(model.current.correctAnswer);
      model.next();
    }
    expect(model.finished, isTrue);
    expect(model.score, 5);
  });

  test('Restart resets progress', () {
    model.answer(model.current.correctAnswer);
    model.next();
    model.start();

    expect(model.score, 0);
    expect(model.questionNumber, 1);
    expect(model.finished, isFalse);
  });
}
