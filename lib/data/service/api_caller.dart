import 'dart:convert';
import 'package:http/http.dart';
import 'package:task_manager_ostad_m12/controller/auth_controller.dart';
import 'package:task_manager_ostad_m12/data/model/api_response.dart';

class ApiCaller {
  static Future<ApiResponse> getRequest({required String url}) async {
    Response response = await get(
      Uri.parse(url),
      headers: {'token': AuthController.accessToken.toString()},
    );

    print('URL: $url');
    print('Response Body =====: ${response.body}');

    if (response.statusCode == 200) {
      return ApiResponse(
        responseCode: response.statusCode,
        responseData: jsonDecode(response.body),
        isSuccess: true,
      );
    } else {
      return ApiResponse(
        responseCode: response.statusCode,
        responseData: jsonDecode(response.body),
        isSuccess: false,
        errorMessage: ' ${jsonDecode(response.body)}',
      );
    }
  }

  static Future<ApiResponse> postRequest({
    required String url,
    Map<String, String>? body,
  }) async {
    Response response = await post(
      Uri.parse(url),
      headers: {
        'token': AuthController.accessToken.toString(),
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },

      body: body != null ? jsonEncode(body) : null,
    );

    print('URL: $url');
    print('Response Body =====: ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 201) {
      return ApiResponse(
        responseCode: response.statusCode,
        responseData: jsonDecode(response.body),
        isSuccess: true,
      );
    } else {
      return ApiResponse(
        responseCode: response.statusCode,
        responseData: jsonDecode(response.body),
        isSuccess: false,
        errorMessage:
            'Request failed with status: ${jsonDecode(response.body)}',
      );
    }
  }

   
}
