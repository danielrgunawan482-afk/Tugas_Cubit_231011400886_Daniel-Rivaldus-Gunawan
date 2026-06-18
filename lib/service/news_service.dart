import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/news_model.dart';

class NewsService {
  Future<List<NewsModel>> getNews() async {
    final response = await http.get(
      Uri.parse('https://newsapi.org/v2/top-headlines?category=sports&country=us&apiKey=e4e08d96e841473abcc7c1e93d24e00d'),
    );

    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      print(data);


      List newsList = data['articles'] ?? [];

      return newsList
          .map((e) => NewsModel.fromJson(e))
          .toList();
    } else {
      throw Exception('Gagal mengambil data');
    }
  }
}