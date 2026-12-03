sealed class ApiException implements Exception {
  const ApiException(this.message);
  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

final class NoConnectionException extends ApiException {
  const NoConnectionException([super.message = 'No internet connection']);
}

final class TimeoutApiException extends ApiException {
  const TimeoutApiException([super.message = 'Request timed out']);
}

final class NotFoundException extends ApiException {
  const NotFoundException([super.message = 'Resource not found']);
}

final class UnauthorizedException extends ApiException {
  const UnauthorizedException([super.message = 'Unauthorized access']);
}

final class ServerException extends ApiException {
  const ServerException([super.message = 'Server error']);
}

final class BadResponseException extends ApiException {
  const BadResponseException([super.message = 'Invalid response format']);
}
