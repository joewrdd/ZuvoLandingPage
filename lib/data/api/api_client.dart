import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:zuvo_landingpage/data/api/exceptions.dart';
import 'package:zuvo_landingpage/data/api/models/token.dart';
import 'package:zuvo_landingpage/data/services/secure_storage_service.dart';

class ApiClient {
  ApiClient._privateConstructor() {
    _dio = _createDio();
    _dioForRefresh = _createDio();
    _dio.interceptors.add(_createInterceptor());
  }

  static final ApiClient _instance = ApiClient._privateConstructor();

  factory ApiClient() => _instance;

  late final Dio _dio;
  late final Dio _dioForRefresh;
  final SecureStorageService _storageService = SecureStorageService();

  // TODO: Change To Actual URL
  static const String _baseUrl = "http://localhost:8000/";

  Dio _createDio() => Dio(
        BaseOptions(
          baseUrl: _baseUrl,
          connectTimeout: const Duration(minutes: 10),
          receiveTimeout: const Duration(minutes: 10),
          responseType: ResponseType.json,
        ),
      );

  InterceptorsWrapper _createInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _storageService.getAccessToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (DioException err, handler) async {
        if (err.response?.statusCode == 401) {
          try {
            if (kDebugMode) {
              print("Token Expired, Attempting to Refresh...");
            }
            final refreshToken = await _storageService.getRefreshToken();
            if (refreshToken == null) {
              throw Exception(
                'No Refresh Token Available. Please Login Again.',
              );
            }

            final response = await _dioForRefresh.post(
              '/auth/refresh-token',
              data: {'refreshToken': refreshToken},
            );

            final tokens = AuthTokens.fromJson(response.data);
            await _storageService.saveTokens(
              accessToken: tokens.accessToken,
              refreshToken: tokens.accessToken,
            );

            err.requestOptions.headers['Authorization'] =
                'Bearer ${tokens.accessToken}';

            final retryResponse = await _dio.fetch(err.requestOptions);
            return handler.resolve(retryResponse);
          } catch (e) {
            await _storageService.deleteTokens();
            if (kDebugMode) {
              print("Failed to Refresh Token: $e");
            }
            return handler.next(err);
          }
        }
        return handler.next(err);
      },
    );
  }

  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      return _processResponse(response);
    } on SocketException {
      throw NetworkException.noConnection(endpoint: path);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<dynamic> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return _processResponse(response);
    } on SocketException {
      throw NetworkException.noConnection(endpoint: path);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<dynamic> put(String path, {dynamic data, Options? options}) async {
    try {
      final response = await _dio.put(path, data: data, options: options);
      return _processResponse(response);
    } on SocketException {
      throw NetworkException.noConnection(endpoint: path);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<dynamic> delete(String path, {Options? options}) async {
    try {
      final response = await _dio.delete(path, options: options);
      return _processResponse(response);
    } on SocketException {
      throw NetworkException.noConnection(endpoint: path);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  dynamic _processResponse(Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return response.data;
      case 400:
        throw BadRequestException(
          message: response.data.toString(),
          endpoint: response.requestOptions.path,
        );
      case 401:
        throw UnauthorizedException(
          message: response.data.toString(),
          endpoint: response.requestOptions.path,
        );
      case 403:
        throw ForbiddenException(
          message: response.data.toString(),
          endpoint: response.requestOptions.path,
        );
      case 404:
        throw NotFoundException(
          message: response.data.toString(),
          endpoint: response.requestOptions.path,
        );
      case 409:
        throw ConflictException(
          message: response.data.toString(),
          endpoint: response.requestOptions.path,
        );
      case 422:
        throw UnprocessableEntityException(
          message: response.data.toString(),
          endpoint: response.requestOptions.path,
        );
      case 429:
        throw RateLimitExceededException(
          message: response.data.toString(),
          endpoint: response.requestOptions.path,
        );
      case 500:
        throw InternalServerException(
          message: response.data.toString(),
          endpoint: response.requestOptions.path,
        );
      case 502:
        throw BadGatewayException(
          message: response.data.toString(),
          endpoint: response.requestOptions.path,
        );
      case 503:
        throw ServiceUnavailableException(
          message: response.data.toString(),
          endpoint: response.requestOptions.path,
        );
      case 504:
        throw GatewayTimeoutException(
          message: response.data.toString(),
          endpoint: response.requestOptions.path,
        );
      default:
        throw ApiExceptionFactory.fromStatusCode(
          response.statusCode ?? 0,
          message: response.data.toString(),
          endpoint: response.requestOptions.path,
        );
    }
  }

  Exception _handleDioError(DioException e) {
    final endpoint = e.requestOptions.path;

    if (e.type == DioExceptionType.connectionTimeout) {
      return TimeoutException.connection(
        Duration(
            milliseconds:
                e.requestOptions.connectTimeout?.inMilliseconds ?? 30000),
        endpoint: endpoint,
      );
    } else if (e.type == DioExceptionType.sendTimeout) {
      return TimeoutException.write(
        Duration(
            milliseconds:
                e.requestOptions.sendTimeout?.inMilliseconds ?? 30000),
        endpoint: endpoint,
      );
    } else if (e.type == DioExceptionType.receiveTimeout) {
      return TimeoutException.read(
        Duration(
            milliseconds:
                e.requestOptions.receiveTimeout?.inMilliseconds ?? 30000),
        endpoint: endpoint,
      );
    } else if (e.response != null) {
      // The request was made and the server responded with a status code
      // that falls out of the range of 2xx and is also not 401.
      return _processResponse(e.response!);
    } else {
      // Something happened in setting up or sending the request that triggered an Error
      return ApiExceptionFactory.fromHttpClientError(
        e,
        endpoint: endpoint,
        additionalDetails: {'dio_error_type': e.type.toString()},
      );
    }
  }
}
