import 'package:dio/dio.dart';
import 'package:flutter_start/http/base_dio.dart';

class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;

  late final Dio _dio;

  ApiClient._internal() {
    _dio = BaseDio.getInstance(); // reuse your existing Dio setup
  }

  // ─── GET ────────────────────────────────────────────────
  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParams,
    required T Function(dynamic) fromJson,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParams,
      );
      return fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ─── POST ───────────────────────────────────────────────
  Future<T> post<T>(
    String path, {
    dynamic body,
    required T Function(dynamic) fromJson,
  }) async {
    try {
      final response = await _dio.post(path, data: body);
      return fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ─── PATCH ──────────────────────────────────────────────
  Future<T> patch<T>(
    String path, {
    dynamic body,
    required T Function(dynamic) fromJson,
  }) async {
    try {
      final response = await _dio.patch(path, data: body);
      return fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ─── DELETE ─────────────────────────────────────────────
  Future<void> delete(String path) async {
    try {
      await _dio.delete(path);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ─── Centralized Error Handler ───────────────────────────
  Exception _handleError(DioException e) {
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
}