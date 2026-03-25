import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../common/result.dart';
import '../error/failure.dart';

Future<Result<T>> executeApi<T>(Future<T> Function() apiCall) async {
  try {
    final result = await apiCall.call();
    return Success(result);
  } catch (ex, stackTrace) {
    if (ex is DioException) {
      final failure = ServerFailure.fromDioException(ex);

      debugPrint("Status Code: ${ex.response?.statusCode}");
      debugPrint("Response Data: ${ex.response?.data}");
      log("Dio Error: ${ex.message}");
      log("Raw Backend Message: ${failure.rawMessage}");
      log("Error Key: ${failure.errorKey}");

      return Error(failure);
    }
    if (ex is Failure) {
      log("Failure: ${ex.errorKey}");
      return Error(ex);
    }
    log("Unexpected Error: $ex");
    log("StackTrace: $stackTrace");

    return const Error(ServerFailure(errorKey: 'error_unexpected'));
  }
}
