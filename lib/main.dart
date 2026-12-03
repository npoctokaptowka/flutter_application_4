import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'widgets/animal_list.dart';
import 'interceptors/auth_interceptor.dart';
import 'services/animal_service.dart';

void main() {
  setupService();
  runApp(const MyApp());
}

void setupService() {
  GetIt.instance.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://api.api-ninjas.com/v1/',
      ),
    );

    dio.interceptors.addAll([
      AuthInterceptor('BhXleOMeWDfAQeCyaRnnkWglP61PRqvsKO4M32rc'),
      PrettyDioLogger(
        requestHeader: false,
        responseBody: true,
      ),
    ]);

    return dio;
  });

  GetIt.instance.registerLazySingleton<AnimalService>(
    () => AnimalService(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Энциклопедия животных'),
        ),
        body: const AnimalList(),
      ),
    );
  }
}