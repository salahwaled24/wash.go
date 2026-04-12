import 'package:dio/dio.dart';

abstract class Failure {
  final String errorKey;
  final String? rawMessage;

  const Failure({
    required this.errorKey,
    this.rawMessage,
  });
}

class ServerFailure extends Failure {
  const ServerFailure({
    required super.errorKey,
    super.rawMessage,
  });

  factory ServerFailure.fromDioException(DioException dioExep) {
    switch (dioExep.type) {
      case DioExceptionType.connectionTimeout:
        return const ServerFailure(
          errorKey: 'error_connection_timeout',
        );

      case DioExceptionType.sendTimeout:
        return const ServerFailure(
          errorKey: 'error_send_timeout',
        );

      case DioExceptionType.receiveTimeout:
        return const ServerFailure(
          errorKey: 'error_receive_timeout',
        );

      case DioExceptionType.badCertificate:
        return const ServerFailure(
          errorKey: 'error_bad_certificate',
        );

      case DioExceptionType.connectionError:
        if (dioExep.error.toString().contains('SocketException')) {
          return const ServerFailure(
            errorKey: 'error_no_internet',
          );
        } else {
          return const ServerFailure(
            errorKey: 'error_connection_error',
          );
        }

      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(dioExep);

      case DioExceptionType.unknown:
        if (dioExep.error.toString().contains('HandshakeException')) {
          return const ServerFailure(
            errorKey: 'error_ssl_failed',
          );
        }
        return const ServerFailure(
          errorKey: 'error_unexpected',
        );

      default:
        return const ServerFailure(
          errorKey: 'error_unexpected',
        );
    }
  }

  factory ServerFailure.fromResponse(DioException dioExep) {
    final response = dioExep.response;

    if (response == null) {
      return const ServerFailure(
        errorKey: 'error_unexpected',
      );
    }

    String? message;

    if (response.data is String) {
      message = response.data;
    } else if (response.data is Map<String, dynamic>) {
      message =
          response.data['error'] ??
              response.data['message'];
    }

    final mappedKey = BackendErrorMapper.map(message);

    return ServerFailure(
      errorKey: mappedKey,
      rawMessage: message,
    );
  }
}
class BackendErrorMapper {
  static String map(String? backendMessage) {
    if (backendMessage == null) {
      return 'error_unexpected';
    }

    final message = backendMessage.toLowerCase().replaceAll(' ', '');

    if (message.contains('invalidpassword')) {
      return 'error_invalid_password';
    }

    if (message.contains('invalidemailorphonenumber') ||
        message.contains('invalidcredentials')) {
      return 'error_invalid_credentials';
    }

    if (message.contains('usernotfound')) {
      return 'error_user_not_found';
    }
    if (message.contains('unauthorized')) {
      return 'error_unauthorized';
    }
if(message.contains("invalidotp")){
  return "error_invalid_otp";
}
    if (message.contains('suspended')) {
      return 'error_account_suspended';
    }

    return 'error_unexpected';
  }
}