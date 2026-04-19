import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:sneakers_app/models/SneakersModel.dart';


class ApiService {
  static final String sneakersURL =
      "https://shoes-collections.p.rapidapi.com/shoes";
  static final String rapidApiKey =
      "e6a80d14c2msh0f67a71628d5689p15b287jsn53921ba86019";

  static Future<List<SneakersModel>> getSneakers() async {
    print('request sent!');
    try {
      final response = await http
          .get(Uri.parse(sneakersURL), headers: {"x-rapidapi-key": rapidApiKey});

      if (response.statusCode >= 200 && response.statusCode < 300) {
        print('Successfully get a data ${response.statusCode}');
        final List<dynamic> data = json.decode(response.body);
        return data.map((element) => SneakersModel.fromJson(element)).toList();
      } else {
        print('Unsuccess ${response.body}');
        throw HttpException(response.body);
      }
    } on HttpException catch (_) {
      throw HttpException("Try again !");
    } on SocketException catch (_) {
      throw SocketException("Check your internet connection !");
    } on TimeoutException catch (_) {
      throw TimeoutException('Try again !');
    } catch (error) {
      throw Exception('Something went wrong !');
    }
  }
}