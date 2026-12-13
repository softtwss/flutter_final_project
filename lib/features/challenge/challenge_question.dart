import '../catalogue/summer_place.dart';

class ChallengeQuestion {
  ChallengeQuestion({required this.place, required List<String> options})
    : options = List.unmodifiable(options);

  final SummerPlace place;
  final List<String> options;

  String get correctAnswer => place.country;

  bool isCorrect(String answer) => answer == correctAnswer;
}
