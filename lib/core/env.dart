abstract final class Env {
  static const String name = String.fromEnvironment(
    'ENV',
    defaultValue: 'development',
  );

  static const bool useFakes = bool.fromEnvironment(
    'USE_FAKES',
    defaultValue: false,
  );

  static const String catalogueHost = 'en.wikipedia.org';

  static const String cataloguePath = '/w/api.php';

  static const String collectionHost = String.fromEnvironment(
    'COLLECTION_HOST',
    defaultValue: '6b1453ceaa93651fbc35ec2c.mockapi.io',
  );

  static const String collectionPath = '/api/v1/discoveries';
}
