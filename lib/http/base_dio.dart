import 'package:dio/dio.dart';
import 'package:flutter_start/http/services/token_manager.dart';

class BaseDio {
  static const String _baseUrl = "http://localhost:8080/api/v1/";
  static const int _connectTimeout = 30000;
  static const int _receiveTimeout = 30000;

  // ─── Singleton Dio instance ──────────────────────────────
  static Dio? _dioInstance;

  static Dio getInstance() {
    _dioInstance ??= _createDio();
    return _dioInstance!;
  }

  static Dio _createDio() {
    final dio = Dio();

    dio.options = BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: Duration(milliseconds: _connectTimeout),
      receiveTimeout: Duration(milliseconds: _receiveTimeout),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    dio.interceptors.addAll([
      _authInterceptor(),
      LogInterceptor(
        request: true,
        responseBody: true,
        requestBody: true,
        error: true,
      ),
    ]);

    return dio;
  }

  // ─── Reusable GET ────────────────────────────────────────
  static Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParams,
    required T Function(dynamic) fromJson,
  }) async {
    try {
      final response = await getInstance().get(
        path,
        queryParameters: queryParams,
      );
      return fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ─── Reusable POST (JSON) ────────────────────────────────
  static Future<T> post<T>(
    String path, {
    dynamic body,
    required T Function(dynamic) fromJson,
  }) async {
    try {
      final response = await getInstance().post(path, data: body);
      return fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ─── Reusable POST (Multipart) ───────────────────────────
  static Future<T> postMultipart<T>(
    String path, {
    required FormData formData,
    required T Function(dynamic) fromJson,
  }) async {
    try {
      final response = await getInstance().post(
        path,
        data: formData,
        options: Options(
          headers: {'Content-Type': 'multipart/form-data'},
        ),
      );
      return fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ─── Reusable PATCH ──────────────────────────────────────
  static Future<T> patch<T>(
    String path, {
    dynamic body,
    required T Function(dynamic) fromJson,
  }) async {
    try {
      final response = await getInstance().patch(path, data: body);
      return fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ─── Reusable DELETE ─────────────────────────────────────
  static Future<void> delete(String path) async {
    try {
      await getInstance().delete(path);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ─── Auth Interceptor ────────────────────────────────────
  static Interceptor _authInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (DioException error, handler) async {
        if (error.response?.statusCode == 401) {
          final refreshed = await _refreshToken();
          if (refreshed) {
            handler.resolve(await _retry(error.requestOptions));
            return;
          }
        }
        handler.next(error);
      },
    );
  }

  // ─── Error Handler ───────────────────────────────────────
  static Exception _handleError(DioException e) {
    final status = e.response?.statusCode;
    final message = e.response?.data?['message'] ?? e.message;
    switch (status) {
      case 400: return Exception('Bad Request: $message');
      case 401: return Exception('Unauthorized: $message');
      case 403: return Exception('Forbidden: $message');
      case 404: return Exception('Not Found: $message');
      case 500: return Exception('Server Error: $message');
      default:  return Exception('Network Error: $message');
    }
  }

  static Future<String?> _getToken() async {
    return await TokenManager.getToken();
  }

  static Future<bool> _refreshToken() async {
    return false;
  }

  static Future<Response> _retry(RequestOptions requestOptions) async {
    final options = Options(
      method: requestOptions.method,
      headers: requestOptions.headers,
    );
    return getInstance().request(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
    );
  }
}