import 'dart:convert';
import 'package:histoires_prophetes/models/StoryModel.dart';
import 'package:http/http.dart' as http;

class StoryService {
  static const String baseUrl = ''; //a modifier

  static Future<List<StoryModel>> fetchStories(int prophetId) async {
    final response = await http.get(Uri.parse('$baseUrl?prophet_id=$prophetId'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => StoryModel.fromJson(e)).toList();
    } else {
      throw Exception('Erreur lors de la récupération des stories');
    }
  }
}