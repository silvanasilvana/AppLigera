import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io';
import 'package:dio/dio.dart';

//class ApiClient {
//  Future<Uint8List> removeBgApi(String imagePath) async {
//  var request = http.MultipartRequest(
//       "POST", Uri.parse("https://api.remove.bg/v1.0/removebg"));
//   request.files
//       .add(await http.MultipartFile.fromPath("image_file", imagePath));
//   request.headers.addAll(
//       {"X-API-Key": "nfYzEgVG8RF56jvHvnb5467"}); //Put Your API key HERE
//   final response = await request.send();
//   if (response.statusCode == 200) {
//     http.Response imgRes = await http.Response.fromStream(response);
//     return imgRes.bodyBytes;
//   } else {
//     throw Exception("Error occurred with response ${response.statusCode}");
//   }
// }
//}
import 'package:universal_html/html.dart' as html;

class ApiClient {
  Future<Uint8List> removeBgApi(String imagePath) async {
    if (kIsWeb) {
      // Implement file upload using http package for web platform
      // TODO: Implement web file upload logic here
      throw Exception("File upload is not supported in web platform.");
    } else {
      // Implement file upload using http package for mobile platform
      var file = File(imagePath);
      var formData = FormData.fromMap({
        "image_file": await MultipartFile.fromFile(file.path),
      });
      var dio = Dio();
      dio.options.headers["X-API-Key"] = "nfYzEgVG8RF56jvHvnb5467";
      var response = await dio.post(
        "https://api.remove.bg/v1.0/removebg",
        data: formData,
      );
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception("Error occurred with response ${response.statusCode}");
      }
    }
  }
}
