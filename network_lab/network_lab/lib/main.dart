import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'novik.dart';
import 'seal.dart';
import 'wel.dart';

void setup() {
  GetIt.I.registerLazySingleton<Dio>(() {
    final novik = Dio(BaseOptions(baseUrl: 'https://api.api-ninjas.com/v1'));
    novik.interceptors.add(Novik('AkjvH2z9SBeNUKbxMKOsHmv7vsIrjIUUVKzlAs1x'));
    novik.interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
    ));
    return novik;
  });

  GetIt.I.registerLazySingleton<Wel>(() => Wel(GetIt.I<Dio>()));
}

void main() {
  setup();
  runApp(const MaterialApp(home: Seal()));
}
