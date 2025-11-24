import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class NewsapiServices {
  final Dio dio;
  final String baseUrl;
  final String apiKey;

  NewsapiServices({
    required this.dio,
    this.baseUrl = 'https://newsapi.org/v2',
  }) : apiKey = dotenv.env['NEWS_API_KEY'] ?? '' {
    dio.options.baseUrl = baseUrl;
    dio.options.connectTimeout = const Duration(seconds: 8);
    dio.options.receiveTimeout = const Duration(seconds: 8);
  }

  Future<List<Map<String, dynamic>>> getTopHeadlines(String category) async {
    try {
      final response = await dio.get(
        "/top-headlines",
        queryParameters: {
          "country": "us",
          "category": category,
          "apiKey": apiKey, // use the instance apiKey
        },
      );

      final data = response.data;
      if (data == null) return [];
      if (data is Map && data['status'] != null && data['status'] != 'ok') {
        // API returned an error status
        return [];
      }

      final rawArticles = data["articles"];
      if (rawArticles is! List) return [];

      final articles = List<Map<String, dynamic>>.from(rawArticles);
      return articles;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }
  String _handleError(DioException e)
  {
    if(e.type == DioExceptionType.connectionTimeout)
    {
      return "Connection timeout";
    }
    else if(e.type == DioExceptionType.receiveTimeout)
    {
      return "Receive timeout";
    }
    else if(e.type == DioExceptionType.badResponse)
    {
      return "Server error: ${e.response?.statusCode}";
    }
    return "Unexpected error occurred";
  }
}