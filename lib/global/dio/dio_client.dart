
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_delivery/global/dio/app_interceptor.dart';
import 'package:pn_fl_foody_delivery/global/utils/constants.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

// TODO put Base Url
const baseUrl = "http://192.168.1.41:3030";
const apiUrl = '$baseUrl/api/';
String storagePath = '$baseUrl/storage/';


@singleton
class DioClient {
  factory DioClient() {
    return _instance;
  }

  DioClient._() {
    final baseOptions = BaseOptions(
      baseUrl: baseUrl,
      receiveTimeout: AppConstants.duration15s,
      connectTimeout: AppConstants.duration15s,
      sendTimeout: AppConstants.duration15s,
    );

    _dio = Dio(baseOptions);

    _dio.interceptors.add(AppInterceptor());

    _dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        maxWidth: 98,
        compact: true,
        logPrint: dioPrint,
      ),
    );
  }

  static final DioClient _instance = DioClient._();
  late final Dio _dio;

  Future<Response<dynamic>> get(
      String endpoint, {
        Map<String, dynamic>? queries,
        Map<String, dynamic>? headers,
        Map<String, dynamic>? data,
        Options? options,
      }) async {
    return _dio.get(
      endpoint,
      queryParameters: queries,
      data: data,
      options: options ?? Options(headers: headers),
    );
  }

  Future<Response<dynamic>> post(
      String endpoint, {
        Map<String, dynamic>? queries,
        dynamic data,
        Map<String, dynamic>? headers,
        Options? options,
      }) async {
    return _dio.post(
      endpoint,
      queryParameters: queries,
      data: data,
      options: options ?? Options(headers: headers),
    );
  }

  Future<Response<dynamic>> put(
      String endpoint, {
        dynamic data,
        Map<String, dynamic>? headers,
        Options? options,
      }) async {
    return _dio.put(
      endpoint,
      data: data,
      options: options ?? Options(headers: headers),
    );
  }

  Future<Response<dynamic>> delete(
      String endpoint, {
        dynamic data,
        Map<String, dynamic>? headers,
        Options? options,
      }) async {
    return _dio.delete(
      endpoint,
      data: data,
      options: options ?? Options(headers: headers),
    );
  }
}

void dioPrint(Object object) {
  debugPrint(object.toString());
}
