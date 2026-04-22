import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/main_home/food_module/career_view/Model/file_upload_model.dart';
import 'package:willcartfood/utility/api_manager/config/base_api.dart';
import 'package:willcartfood/utility/api_manager/config/env/env.dart';

class FileUploadRepository extends FoodBaseApi {
  final authPref = AuthenticationTokenSharedPref();
  Future<FileUploadModel> uploadImage(File? filePath, job_id) async {
    String? fileName = filePath?.path.split('/').last;
    final formData = dio.FormData.fromMap({
      "access_token": await authPref.getAccessToken(),
      'cv': filePath == null
          ? null
          : await dio.MultipartFile.fromFile(filePath.path, filename: fileName),
      'job_id': job_id,
    });
    try {
      dio.Response response = await dioClient()
          .post('$baseUrl/customer/job_posts/apply', data: formData);
      if (response.statusCode == 200) {
        var result = response.data;
        // Map<String, dynamic> jsonMap = json.decode(response.data);
        print(result);
        return FileUploadModel.fromJson(result);
      }
    } catch (e) {
      if (e is dio.DioException) {
        if (e.response?.statusCode == 500) {
          Fluttertoast.showToast(
              msg: 'Server Error', backgroundColor: Colors.red);
        } else {
          Fluttertoast.showToast(
              msg: "${e.response.toString()}",
              // backgroundColor: appthemeColor,
              fontSize: 12,
              gravity: ToastGravity.BOTTOM,
              textColor: Colors.white);
        }
      }
      rethrow;
    }
    return FileUploadModel(errorCode: '', message: '', title: '');
  }
}
