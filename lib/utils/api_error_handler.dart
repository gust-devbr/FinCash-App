import 'package:dio/dio.dart';

class ApiErrorHandler {
  static String getMessage(
    DioException exception, {
    String defaultMessage = 'Ocorreu um erro inesperado',
  }) {
    final responseData = exception.response?.data;

    if (responseData is Map) {
      final message = responseData['message'];

      if (message is String && message.isNotEmpty) {
        return message;
      }

      if (message is List && message.isNotEmpty) {
        return message.join('\n');
      }
    }

    if (responseData is String && responseData.isNotEmpty) {
      return responseData;
    }

    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Tempo limite de conexão excedido';

      case DioExceptionType.connectionError:
        return 'Não foi possível conectar ao servidor';

      case DioExceptionType.cancel:
        return 'Requisição cancelada';

      default:
        return defaultMessage;
    }
  }
}
