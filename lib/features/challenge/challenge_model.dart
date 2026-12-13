import 'dart:math';

import 'package:flutter/foundation.dart';

import '../catalogue/summer_place.dart';
import 'challenge_question.dart';

class ChallengeModel extends ChangeNotifier {
  ChallengeModel({Random? random}) : _random = random ?? Random() {
    start();
  }

  final Random _random;

  static const _missingImages = {
    'Kelingking Beach',
    'Pink Beach (Komodo)',
    'Benagil Cave',
    'Sete Cidades',
    'Kolsai Lakes',
    'Tumpak Sewu',
    'My Son',
  };

  List<ChallengeQuestion> _questions = [];
  int _index = 0;
  int _score = 0;
  String? _selectedAnswer;
  bool _finished = false;

  int get score => _score;
  int get total => _questions.length;
  int get questionNumber => _index + 1;
  bool get finished => _finished;
  String? get selectedAnswer => _selectedAnswer;

  ChallengeQuestion get current => _questions[_index];

  double get progress => total == 0 ? 0 : questionNumber / total;

  String get resultTitle {
    if (_score == total) return 'World Explorer!';
    if (_score >= 3) return 'Wonderful work!';
    return 'Keep exploring!';
  }

  void start() {
    final places =
        SummerPlace.all
            .where((place) => !_missingImages.contains(place.title))
            .toList()
          ..shuffle(_random);

    final countries = SummerPlace.all
        .map((place) => place.country)
        .toSet()
        .toList();

    _questions = places.take(5).map((place) {
      final alternatives =
          countries.where((country) => country != place.country).toList()
            ..shuffle(_random);

      final options = [place.country, ...alternatives.take(3)]
        ..shuffle(_random);

      return ChallengeQuestion(place: place, options: options);
    }).toList();

    _index = 0;
    _score = 0;
    _selectedAnswer = null;
    _finished = false;

    notifyListeners();
  }

  void answer(String value) {
    if (_finished || _selectedAnswer != null) return;
    if (!current.options.contains(value)) return;

    _selectedAnswer = value;

    if (current.isCorrect(value)) {
      _score++;
    }

    notifyListeners();
  }

  void next() {
    if (_selectedAnswer == null || _finished) return;

    if (_index == total - 1) {
      _finished = true;
    } else {
      _index++;
      _selectedAnswer = null;
    }

    notifyListeners();
  }
}
