import 'dart:convert';
import 'package:histoires_prophetes/config/api_config.dart';
import 'package:histoires_prophetes/models/ProphetModel.dart';
import 'package:http/http.dart' as http;

class ProphetService {
  static Future<List<ProphetModel>> fetchProphets() async {
    final response = await http.get(Uri.parse(ApiConfig.prophetsUrl));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => ProphetModel.fromJson(e)).toList();
    } else {
      throw Exception('Erreur lors de la récupération des prophètes');
    }
  }
}


