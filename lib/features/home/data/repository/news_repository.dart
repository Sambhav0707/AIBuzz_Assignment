import 'dart:convert';

import 'package:aibuzz_assignment/features/home/data/models/news_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class NewsRepository {
  Future<NewsModel> getNews() async {
    try {
      debugPrint('=== NEWS REPOSITORY LOGS ===');
      debugPrint('Attempting to get environment variables...');

      final apiUrl = dotenv.get('API_URL');
      final apiKey = dotenv.get('API_KEY');
      final fullUrl = '$apiUrl$apiKey';

      debugPrint('API URL: $apiUrl');
      debugPrint(
        'API KEY: ${apiKey.substring(0, 10)}...',
      ); // Show only first 10 chars for security
      debugPrint('Full URL: $fullUrl');
      debugPrint('Making HTTP request...');

      final response = await http.get(Uri.parse(fullUrl));

      debugPrint('Response Status Code: ${response.statusCode}');
      debugPrint('Response Headers: ${response.headers}');

      if (response.statusCode == 200) {
        debugPrint('✅ Success! Response body length: ${response.body.length}');
        debugPrint(
          'Response body preview: ${response.body.substring(0, 200)}...',
        );

        final newsModel = NewsModel.fromJson(json.decode(response.body));
        debugPrint('Parsed NewsModel - Status: ${newsModel.status}');
        debugPrint(
          'Parsed NewsModel - Total Results: ${newsModel.totalResults}',
        );
        debugPrint(
          'Parsed NewsModel - Articles Count: ${newsModel.results.length}',
        );

        return newsModel;
      } else {
        debugPrint('❌ HTTP Error: ${response.statusCode}');
        debugPrint('Error response body: ${response.body}');

        return NewsModel(
          status: 'error',
          totalResults: 0,
          results: [],
          nextPage: '',
        );
      }
    } catch (e, stackTrace) {
      debugPrint('❌ Exception in getNews: $e');
      debugPrint('Stack trace: $stackTrace');

      if (e.toString().contains('NotInitializedError')) {
        debugPrint(
          '❌ Environment variables not loaded. Check if .env file exists and is properly configured.',
        );
      }

      return NewsModel(
        status: 'error',
        totalResults: 0,
        results: [],
        nextPage: '',
      );
    }
  }

  Future<NewsModel> getMoreNews(String nextPage) async {
    try {
      debugPrint('=== NEWS REPOSITORY LOGS ===');
      debugPrint('Attempting to get environment variables...');

      final apiUrl = dotenv.get('API_URL');
      final apiKey = dotenv.get('API_KEY');
      final fullUrl = '$apiUrl$apiKey&page=$nextPage';

      debugPrint('API URL: $apiUrl');
      debugPrint(
        'API KEY: ${apiKey.substring(0, 10)}...',
      ); // Show only first 10 chars for security
      debugPrint('Full URL: $fullUrl');
      debugPrint('Making HTTP request...');

      final response = await http.get(Uri.parse(fullUrl));

      debugPrint('Response Status Code: ${response.statusCode}');
      debugPrint('Response Headers: ${response.headers}');

      if (response.statusCode == 200) {
        debugPrint('✅ Success! Response body length: ${response.body.length}');
        debugPrint(
          'Response body preview: ${response.body.substring(0, 200)}...',
        );

        final newsModel = NewsModel.fromJson(json.decode(response.body));
        debugPrint('Parsed NewsModel - Status: ${newsModel.status}');
        debugPrint(
          'Parsed NewsModel - Total Results: ${newsModel.totalResults}',
        );
        debugPrint(
          'Parsed NewsModel - Articles Count: ${newsModel.results.length}',
        );

        return newsModel;
      } else {
        debugPrint('❌ HTTP Error: ${response.statusCode}');
        debugPrint('Error response body: ${response.body}');

        return NewsModel(
          status: 'error',
          totalResults: 0,
          results: [],
          nextPage: '',
        );
      }
    } catch (e, stackTrace) {
      debugPrint('❌ Exception in getNews: $e');
      debugPrint('Stack trace: $stackTrace');

      if (e.toString().contains('NotInitializedError')) {
        debugPrint(
          '❌ Environment variables not loaded. Check if .env file exists and is properly configured.',
        );
      }

      return NewsModel(
        status: 'error',
        totalResults: 0,
        results: [],
        nextPage: '',
      );
    }
  }
}
