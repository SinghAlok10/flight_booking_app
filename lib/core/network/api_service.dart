import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = "https://flight.wigian.in/flight_api.php";
  late Dio dio;

  ApiService() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          "Content-Type": "application/json",
        },
      ),
    );

    // Logging
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
      ),
    );

    // Exponential Backoff Retry
    dio.interceptors.add(
      RetryInterceptor(
        dio: dio,
        logPrint: print, // specify log function
        retries: 3, // retry count
        retryDelays: const [
          Duration(seconds: 1), // wait 1 sec before first retry
          Duration(seconds: 2), // wait 2 sec before second retry
          Duration(seconds: 3), // wait 3 sec before third retry
        ],
      ),
    );
  }

  Future<Response> post(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    final connectivityResult = await Connectivity().checkConnectivity();
    final isOffline = connectivityResult.contains(ConnectivityResult.none);
    
    final prefs = await SharedPreferences.getInstance();
    final cacheKey = "cache_\$endpoint\_\${jsonEncode(body).hashCode}";

    if (isOffline) {
      final cachedData = prefs.getString(cacheKey);
      if (cachedData != null) {
        // Return cached response in offline mode
        return Response(
          requestOptions: RequestOptions(path: endpoint),
          data: jsonDecode(cachedData),
          statusCode: 200,
        );
      } else {
        throw Exception("No internet connection and no cached data available.");
      }
    }

    try {
      final response = await dio.post(
        endpoint,
        data: body,
      );

      // Cache successful response
      if (response.statusCode == 200 && response.data != null) {
        await prefs.setString(cacheKey, jsonEncode(response.data));
      }

      return response;
    } on DioException catch (e) {
      if (e.response != null) {
        final errorMsg = e.response?.data is Map 
            ? e.response?.data['error'] 
            : "Server error \${e.response?.statusCode}";
        throw Exception(errorMsg ?? "Something went wrong");
      } else {
        // Try to load from cache if network fails unexpectedly
        final cachedData = prefs.getString(cacheKey);
        if (cachedData != null) {
          return Response(
            requestOptions: RequestOptions(path: endpoint),
            data: jsonDecode(cachedData),
            statusCode: 200,
          );
        }
        throw Exception("Network error: \${e.message}");
      }
    }
  }
}