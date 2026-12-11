import 'api_exception.dart';

String apiErrorMessage(ApiException error) {
  return switch (error) {
    NoConnectionException() =>
      'You are offline. Check your internet connection.',
    UnauthorizedException() =>
      'Your session has expired. Please sign in again.',
    NotFoundException() => 'This discovery is no longer available.',
    ServerException(:final statusCode) =>
      'Server error ($statusCode). Please try again.',
    BadResponseException() => 'Something went wrong while loading data.',
    ClientException(:final statusCode) =>
      'Request failed ($statusCode). Please try again.',
  };
}
