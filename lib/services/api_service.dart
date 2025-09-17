import 'package:dio/dio.dart';
import 'package:dartz/dartz.dart';
import '../models/login_request_model.dart';
import '../models/login_response_model.dart';
import '../constants/app_constant.dart';

class AuthService {
  final Dio dio;

  AuthService({Dio? dio})
    : dio = dio ?? Dio(BaseOptions(baseUrl: AppConstant.baseUrl));

  Future<Either<String, LoginResponse>> login(LoginRequest request) async {
    try {
      final response = await dio.post(
        '/api/auth/login',
        data: request.toJson(),
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            // 'Authorization': 'Bearer $token', // jika nanti pakai token
          },
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['token'] != null) {
          return Right(LoginResponse.fromJson(data));
        } else if (data['error'] != null) {
          return Left(data['error']);
        } else {
          return Left('Terjadi kesalahan server');
        }
      } else {
        return Left('Terjadi kesalahan server: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final data = e.response!.data;
        if (data is Map && data['error'] != null) {
          return Left(data['error']);
        } else {
          return Left('Terjadi kesalahan server');
        }
      } else {
        return Left('Terjadi kesalahan: ${e.message}');
      }
    } catch (e) {
      return Left('Terjadi kesalahan: $e');
    }
  }
}
