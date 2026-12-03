import 'package:dio/dio.dart';
import 'lolkek.dart';

class Wel {
  final Dio novik;

  Wel(this.novik);

  Future<List<Lolkek>> search(String name) async {
    final response = await novik.get(
      '/animals',
      queryParameters: {'name': name},
    );
    final data = response.data as List;
    return data
        .map((e) => Lolkek.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
