import 'package:dio/dio.dart';
import 'package:flutter05_photo_dio/Photo.dart';

class Photorepositorydio {
  final dio = Dio();

  Future<List<Photo>> findAll() async {
    final response = await dio.get(
      "https://jsonplaceholder.typicode.com/photos",
    );

    // dynamic 런타임에 타입값 할당
    List<dynamic> responseBody = response.data;
    List<Photo> photoList = responseBody.map((e) => Photo.fromJson(e)).toList();

    return photoList;
  }
}
