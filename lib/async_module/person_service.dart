import 'package:flutter/foundation.dart';
import 'the_person_model.dart';
import 'package:http/http.dart' as http;
import 'api_key.dart';
import 'person_detail_model.dart';

class PersonService {
  final _baseUrl = "https://api.themoviedb.org/3/person";

  Future<ThePersonModel> read() async {
    try {
      final url = Uri.parse("$_baseUrl/popular?api_key=$apikey");

      http.Response res = await http.get(url);
      if (res.statusCode == 200) {
        return compute(thePersonModelFromJson, res.body);
      } else {
        throw Exception("Error status code ${res.statusCode}");
      }
    } catch (e) {
      throw Exception("Error status code :  ${e.toString()}");
    }
  }

  Future<PersonDetailModel> get(String personId) async {
    try {
      final url = Uri.parse("$_baseUrl/$personId?api_key=$apikey");

      http.Response res = await http.get(url);
      if (res.statusCode == 200) {
        return compute(personDetailModelFromJson, res.body);
      } else {
        throw Exception("Error status code ${res.statusCode}");
      }
    } catch (e) {
      throw Exception("Error :  ${e.toString()}");
    }
  }
}
