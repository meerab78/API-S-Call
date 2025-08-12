// ignore_for_file: avoid_print

import 'dart:convert';
import 'package:list_data_api/post_model.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  Future<List<PostModel>?> getPostWithModel() async {
    try {
      var url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
      print('Fetching from: $url');

      var response = await http.get(url);

      print(' Status Code: ${response.statusCode}');
      if (response.statusCode == 200) {
        print('Response sample: ${response.body.substring(0, 100)}...');
        List<PostModel> model = List<PostModel>.from(
          json.decode(response.body).map((x) => PostModel.fromJson(x)),
        );
        return model;
      } else {
        print(' API Error: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (e) {
      print(' Exception: $e');
    }

    return null;
  }

Future<dynamic> getPostWithoutModel() async {
    try {
      var url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
      print('Fetching from: $url');

      var response = await http.get(url);

      print(' Status Code: ${response.statusCode}');
      if (response.statusCode == 200) {
        print('Response sample: ${response.body.substring(0, 100)}...');
        final model = json.decode(response.body);
        return model;
      } else {
        print(' API Error: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (e) {
      print(' Exception: $e');
    }

    return null;
  }


}
