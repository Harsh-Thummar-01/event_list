import 'dart:convert';

import 'package:event_list_task/core/constants/api_constants.dart';
import 'package:http/http.dart' as http;

class ApiService {
  Future<dynamic> getApi(String path) async {
    try {
      final response = await http.get(
        Uri.parse(ApiConstants.baseUrl + path),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode == 200) {
        final jsonBodyData = jsonDecode(response.body) as dynamic;
        return jsonBodyData;
      } else {
        return null;
      }
    } catch (e) {
      print("Error fetching data: $e");
      return null;
    }
  }
}
