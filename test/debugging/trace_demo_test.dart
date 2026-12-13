import 'package:flutter_test/flutter_test.dart';

int firstDiscovery(List<int> discoveries) {
  return discoveries.isEmpty ? 0 : discoveries.first;
}

void main() {
  test('Empty discovery list is handled safely', () {
    expect(firstDiscovery([]), 0);
  });

  test('Non-empty discovery list returns first element', () {
    expect(firstDiscovery([42, 15]), 42);
  });
}
