import 'dart:math';

import 'package:dio/dio.dart';

import '../core/diagnostic_constants.dart';

/// Computes exponential backoff with jitter and classifies retryable errors.
class RetryManager {
  /// Creates a [RetryManager].
  RetryManager({
    Random? random,
    this.initialDelay = DiagnosticConstants.defaultInitialRetryDelay,
    this.maxDelay = DiagnosticConstants.defaultMaxRetryDelay,
  }) : _random = random ?? Random();

  final Random _random;

  /// Base delay before the first retry.
  final Duration initialDelay;

  /// Upper bound on backoff delay.
  final Duration maxDelay;

  /// Computes the next retry delay for [attemptNumber] (1-indexed) with
  /// full/equal jitter to prevent thundering herds.
  Duration computeBackoffDelay(int attemptNumber) {
    final safeAttempt = attemptNumber < 1 ? 1 : attemptNumber;
    final expFactor = pow(2, min(safeAttempt - 1, 10)).toInt();
    final rawMs = initialDelay.inMilliseconds * expFactor;
    final cappedMs = min(rawMs, maxDelay.inMilliseconds);
    // Equal jitter: 50%..100% of capped delay.
    final half = (cappedMs * 0.5).round();
    final jitter = half > 0 ? _random.nextInt(half + 1) : 0;
    return Duration(milliseconds: half + jitter);
  }

  /// Returns `true` if an HTTP status code represents a transient failure.
  bool isRetryableStatusCode(int? statusCode) {
    if (statusCode == null) {
      return true;
    }
    if (statusCode == 408 || statusCode == 425 || statusCode == 429) {
      return true;
    }
    return statusCode >= 500 && statusCode < 600;
  }

  /// Returns `true` if a [DioException] is transient and safe to retry.
  bool isRetryableDioException(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        return true;
      case DioExceptionType.badResponse:
        return isRetryableStatusCode(exception.response?.statusCode);
      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
        return false;
    }
  }
}
