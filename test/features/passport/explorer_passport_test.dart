import 'package:flutter_test/flutter_test.dart';
import 'package:wonderwall/features/passport/explorer_passport.dart';

void main() {
  test('New explorer starts at zero', () {
    final passport = ExplorerPassport(saved: 0, visited: 0, countries: {});

    expect(passport.level, 'Curious Explorer');
    expect(passport.progress, 0);
    expect(passport.firstDiscovery, isFalse);
  });

  test('Five saved wonders unlock Adventurer', () {
    final passport = ExplorerPassport(
      saved: 5,
      visited: 0,
      countries: {'Italy'},
    );

    expect(passport.level, 'Adventurer');
    expect(passport.collector, isTrue);
    expect(passport.firstAdventure, isFalse);
  });

  test('Five countries unlock world explorer', () {
    final passport = ExplorerPassport(
      saved: 5,
      visited: 1,
      countries: {'Italy', 'Japan', 'Kazakhstan', 'Indonesia', 'Portugal'},
    );

    expect(passport.countryCount, 5);
    expect(passport.worldExplorer, isTrue);
    expect(passport.firstAdventure, isTrue);
  });

  test('Progress never exceeds one', () {
    final passport = ExplorerPassport(
      saved: 48,
      visited: 10,
      countries: {'Italy'},
    );

    expect(passport.progress, 1);
    expect(passport.legendary, isTrue);
  });
}
