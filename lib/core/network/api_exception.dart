import 'package:dio/dio.dart';

class ApiException {
  ApiException._();

  static String getMessage(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timed out.';

      case DioExceptionType.sendTimeout:
        return 'Request timed out.';

      case DioExceptionType.receiveTimeout:
        return 'Server response timed out.';

      case DioExceptionType.connectionError:
        return 'No internet connection.';

      case DioExceptionType.badResponse:
        return _getStatusMessage(error.response?.statusCode);

      case DioExceptionType.cancel:
        return 'Request cancelled.';

      case DioExceptionType.badCertificate:
        return 'Invalid certificate.';

      case DioExceptionType.unknown:
        return 'Something went wrong.';
      case DioExceptionType.transformTimeout:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
  }

  static String _getStatusMessage(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Invalid request.';

      case 401:
        return 'Invalid username or password.';

      case 403:
        return 'Access forbidden.';

      case 404:
        return 'Resource not found.';

      case 500:
        return 'Server error.';

      default:
        return 'Request failed.';
    }
  }
}
