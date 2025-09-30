import 'package:dio/dio.dart';
import 'network_result.dart';

class NetworkClient {
  final Dio dio;
  NetworkClient(this.dio);

  /// GET
  Future<NetworkResult<T>> get<T>(
      String url, {
        Map<String, dynamic>? headers,
        T Function(dynamic data)? converter,
      }) async {
    try {
      final response = await dio.get(
        url,
        options: Options(headers: headers),
      );
      if (response.statusCode == 200) {
        return NetworkResult.success(
            converter != null ? converter(response.data) : response.data);
      } else {
        return NetworkResult.error("Error: ${response.statusCode}");
      }
    } on DioError catch (e) {
      return NetworkResult.error(e.message ?? "Unknown Dio Error");
    } catch (e) {
      return NetworkResult.error(e.toString());
    }
  }

  /// POST
  Future<NetworkResult<T>> post<T>(
      String url, {
        dynamic body,
        Map<String, dynamic>? headers,
        T Function(dynamic data)? converter,
      }) async {
    try {
      final response = await dio.post(
        url,
        data: body,
        options: Options(headers: headers),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return NetworkResult.success(
            converter != null ? converter(response.data) : response.data);
      } else {
        return NetworkResult.error("Error: ${response.statusCode}");
      }
    } on DioError catch (e) {
      return NetworkResult.error(e.message ?? "Unknown Dio Error");
    } catch (e) {
      return NetworkResult.error(e.toString());
    }
  }

  /// PUT
  Future<NetworkResult<T>> put<T>(
      String url, {
        dynamic body,
        Map<String, dynamic>? headers,
        T Function(dynamic data)? converter,
      }) async {
    try {
      final response = await dio.put(
        url,
        data: body,
        options: Options(headers: headers),
      );
      if (response.statusCode == 200) {
        return NetworkResult.success(
            converter != null ? converter(response.data) : response.data);
      } else {
        return NetworkResult.error("Error: ${response.statusCode}");
      }
    } on DioError catch (e) {
      return NetworkResult.error(e.message ?? "Unknown Dio Error");
    } catch (e) {
      return NetworkResult.error(e.toString());
    }
  }

  /// DELETE
  Future<NetworkResult<T>> delete<T>(
      String url, {
        dynamic body,
        Map<String, dynamic>? headers,
        T Function(dynamic data)? converter,
      }) async {
    try {
      final response = await dio.delete(
        url,
        data: body,
        options: Options(headers: headers),
      );
      if (response.statusCode == 200 || response.statusCode == 204) {
        return NetworkResult.success(
            converter != null ? converter(response.data) : response.data);
      } else {
        return NetworkResult.error("Error: ${response.statusCode}");
      }
    } on DioError catch (e) {
      return NetworkResult.error(e.message ?? "Unknown Dio Error");
    } catch (e) {
      return NetworkResult.error(e.toString());
    }
  }
}