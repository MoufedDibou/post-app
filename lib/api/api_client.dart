import 'dart:convert';
import 'package:flutter/material.dart';


import 'package:http/http.dart' as http;
import 'package:postapp/common/util/Api_constants.dart';
import 'package:postapp/common/util/App_strings.dart';


class ApiClient {
  static const String baseUrl = Api_Constants.appBaseUrl;
  static const Duration timeoutDuration = Duration(seconds: 10);




  // جلب المنشورات من API
  static Future<List<Map<String, dynamic>>> fetchPosts() async {
    try {

      final response = await http
          .get(Uri.parse('$baseUrl/posts'))
          .timeout(timeoutDuration);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        
        
        final List<Map<String, dynamic>> posts = [];
        for (var i = 0; i < data.length; i++) {
          final post = Map<String, dynamic>.from(data[i]);
          
          posts.add(post);
        }
        
        return posts;
      } else {
        throw Exception(AppStrings.FailInGetData);
      }
    } catch (e) {
      throw Exception(' ${AppStrings.FailInConnection} : $e');
    }
  }
}