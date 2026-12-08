import 'dart:convert';

import 'package:logger/logger.dart';

class ApiLogger {
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      printTime: false,
    ),
    filter: ProductionFilter(),
  );

  static void logResponse(dynamic response) {
    try {
      // Correct way to log with multiple parameters
      _logger.d('API Response: ${_formatResponse(response)}');
    } catch (e) {
      // Correct error logging
      _logger.e('Failed to log response\nError: $e\n${StackTrace.current}');
    }
  }

  static void logError(dynamic error, [StackTrace? stackTrace]) {
    _logger.e('API Error: $error\n${stackTrace ?? StackTrace.current}');
  }

  static String _formatResponse(dynamic response) {
    try {
      if (response is Map || response is List) {
        final encoder = JsonEncoder.withIndent('  ');
        return encoder.convert(response);
      }
      return response.toString();
    } catch (e) {
      return 'Failed to format response: $e\nRaw: ${response.toString()}';
    }
  }
}