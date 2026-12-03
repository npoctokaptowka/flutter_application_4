import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

class AnimalService {
  final dio = GetIt.instance<Dio>();

  Future<List<dynamic>> fetchAnimals(String name) async {
    final response = await dio.get(
      'animals',
      queryParameters: {'name': name},
    );

    return response.data as List<dynamic>;
  }
}