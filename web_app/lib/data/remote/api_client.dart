import 'package:dio/dio.dart';

class ApiClient {
  ApiClient({Dio? dio}) : _dio = dio ?? _buildDio();

  final Dio _dio;

  static Dio _buildDio() {
    const baseUrl = String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'http://localhost:8000',
    );
    return Dio(BaseOptions(baseUrl: baseUrl));
  }

  Future<List<dynamic>> fetchItems({String? status}) async {
    final response = await _dio.get(
      '/items',
      queryParameters: status == null ? null : {'status': status},
    );
    return response.data as List<dynamic>;
  }

  Future<Map<String, dynamic>> fetchItem(String id) async {
    final response = await _dio.get('/items/$id');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> generate(String id) async {
    final response = await _dio.post('/items/$id/generate');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> approve(String id) async {
    final response = await _dio.post('/items/$id/approve');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateContent(
    String id,
    Map<String, dynamic> content,
  ) async {
    final response = await _dio.put(
      '/items/$id/content',
      data: {'content': content},
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> publish(String id) async {
    final response = await _dio.post('/items/$id/publish');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> restoreVersion(
    String id,
    String versionId,
  ) async {
    final response = await _dio.post('/items/$id/versions/$versionId/restore');
    return response.data as Map<String, dynamic>;
  }
}
