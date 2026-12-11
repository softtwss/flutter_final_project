enum DiscoveryStatus {
  wantToVisit('want_to_visit', 'Want to visit'),
  discovered('discovered', 'Discovered'),
  planning('planning', 'Planning'),
  visited('visited', 'Visited');

  const DiscoveryStatus(this.value, this.label);

  final String value;
  final String label;

  static DiscoveryStatus fromValue(String value) {
    return values.firstWhere((status) => status.value == value);
  }
}
