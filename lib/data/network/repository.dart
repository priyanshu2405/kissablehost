import 'package:dio/dio.dart';
import 'dart:io' as io;

import 'event.dart';
import 'api/request.dart';
import 'api_client.dart';
import 'utils/login_mixin.dart';
import 'exception.dart';

class BaseRepository with LogMixin {
  Dio dio = ApiClient().client;

  BaseRepository(/*{required this.dio}*/);

  Stream<DataEvent<T>> processApi<T>(ApiRequest<T> request) async* {
    //  LoadingDialog.show();
    yield Loading();

    try {
      Response response;

      dynamic payload;
      if (request.useFormData && request.data != null) {
        if (request.data is Map<String, dynamic>) {
          payload = FormData.fromMap(request.data as Map<String, dynamic>);
        } else if (request.data is FormData) {
          payload = request.data; // Already FormData
        } else {
          payload = request.data;
        }
      } else {
        payload = request.data;
      }

      // Enhanced debug logging
      print('🌐 API Request: ${request.type.name} ${request.path}');
      print('📦 Payload type: ${payload.runtimeType}');
      if (payload is FormData) {
        print('📦 FormData fields: ${payload.fields.map((f) => f.key).toList()}');
        print('📦 FormData files: ${payload.files.map((f) => f.key).toList()}');
      }

      Options options = Options(
        headers: {
          ...dio.options.headers,
          if (request.headers != null) ...request.headers!,
          // Ensure proper content type for FormData
          if (payload is FormData) io.HttpHeaders.contentTypeHeader: 'multipart/form-data',
        },
      );



      switch (request.type) {
        case RequestType.get:
          response = await dio.get(
            request.path,
            queryParameters: request.queryParameters,
            data: payload,
            options: Options(
              headers: {
                ...dio.options.headers,
                if (request.headers != null) ...dio.options.headers,
              },
            ),
          );
          break;
        case RequestType.post:
          response = await dio.post(
            request.path,
            data: payload,
            queryParameters: request.queryParameters,
            options: options
          );
          break;
        case RequestType.put:
          response = await dio.put(
            request.path,
            data: payload,
            queryParameters: request.queryParameters,
            options: options
          );
          break;
        case RequestType.delete:
          response = await dio.delete(
            request.path,
            data: payload,
            queryParameters: request.queryParameters,
            options: options
            // options: Options(headers: request.headers),
          );
          break;
      }

      final parsed =
          request.responseParser?.call(response.data) ?? response.data;
      /*   if(kDebugMode) {
        log("⬅️ STATUS : ${response.statusCode}");
        log("⬅️ RESPONSE   : $parsed");
      }*/
      yield Success<T>(parsed);
      // LoadingDialog.hide();
    } catch (error, stacktrace) {
      /*if (kDebugMode) {
        log("⬅️ ERROR: $error");
        log("⬅️ STACK: $stacktrace");
      }*/

      ApiException exception;

      if (error is DioException) {
        if (error.error is io.SocketException ||
            error.type == DioExceptionType.connectionError) {
          exception = InternetConnectionException(
            message: "Please Check Your Internet Connection",
          );
        } else {
          exception =
              handleDioException(error) ??
              UnknownException(message: error.message);
        }
      } else if (error is io.SocketException || error is io.HttpException) {
        exception = InternetConnectionException(
          message: "Please Check Your Internet Connection",
        );
      } else if (error is ApiException) {
        exception = error;
      } else {
        exception = UnknownException(message: error.toString());
      }

      yield Failure<T>(exception);
    }
    /*catch (error, stacktrace) {
      if(kDebugMode) {
        log("⬅️ DATA   : $error");
      }
      switch (error) {
        case DioException():
          if (error.error is TokenExpiredException) {
            processApi(request);
          } else if (error.error is io.SocketException ||
              error.error is io.HttpException) {
            print("internetexception--> ${error.message}");
            InternetConnectionException(
                message: "Please Check Your Internet connection");
          } else {
            var apiException = handleDioException(error);
            print("unAuthorized");
            if (apiException != null) throw apiException;
          }
          break;
        case io.SocketException() || io.HttpException():
          InternetConnectionException(
              message: "Please Check Your Internet connection");
        default:
          printError(error);
          printError(stacktrace);
      }
      rethrow;
    }*/
    finally {
      //  LoadingDialog.hide();
    }
  }

  ApiException? handleDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
        return const InternetConnectionException(
          message: "Please Check Your Internet Connection",
        );
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutException();
      case DioExceptionType.badResponse:
        final responseData = dioException.response?.data;
        if (responseData != null && responseData is Map<String, dynamic>) {
          String finalMessage = "Something went wrong";
          if (responseData['error'] != null &&
              responseData['error'].toString().isNotEmpty) {
            finalMessage = responseData['error'];
          } else if (responseData['message'] != null &&
              responseData['message'].toString().isNotEmpty) {
            finalMessage = responseData['message'];
          }
          return ApiResponseException(
            statusCode: dioException.response?.statusCode ?? -1,
            message: finalMessage,
            error: finalMessage,
          );
        } else {
          return UnknownException(message: dioException.message);
        }

      case DioExceptionType.unknown:
        throw dioException;
      case DioExceptionType.cancel:
      case DioExceptionType.badCertificate:
      case DioExceptionType.connectionError:
        break;
    }
    return null;
  }

  ApiResponseException _handleResponseError(DioException dioException) {
    String? message;
    String? errorMessage; // ✅ capture API "error"

    String? result;
    List<Map<String, dynamic>>? errors;
    final responseData = dioException.response?.data;

    if (responseData is Map<String, dynamic>) {
      if (responseData['message'] is String) message = responseData['message'];

      if (responseData['error'] is List) {
        errors = (responseData['error'] as List).map((dynamic item) {
          if (item is Map<String, dynamic>) {
            return Map<String, dynamic>.from(item);
          }
          return <String, dynamic>{};
        }).toList();
      }

      if (responseData['error'] is String) {
        errorMessage = responseData['error']; // ✅ parse error string
      }

      // if (responseData['result'] is String) result = responseData['result'];
    }
    /* if(kDebugMode) {
      log("⬅️ DATA   : $responseData");
    } */
    return ApiResponseException(
      statusCode: dioException.response?.statusCode ?? -1,
      message: message,
      error:
          errorMessage /*data: MessageModel(error:responseData['message'] ?? "")*/,
    );
  }
}
