sealed class ApiException implements Exception {
  const ApiException();
}

final class NoConnectionException extends ApiException {
  const NoConnectionException();
}

final class UnauthorizedException extends ApiException {
  const UnauthorizedException();
}

final class NotFoundException extends ApiException {
  const NotFoundException();
}

final class ServerException extends ApiException {
  const ServerException(this.statusCode);

  final int statusCode;
}

final class BadResponseException extends ApiException {
  const BadResponseException(this.detail);

  final String detail;
}

final class ClientException extends ApiException {
  const ClientException(this.statusCode);

  final int statusCode;
}
