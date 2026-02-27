import 'package:dio/dio.dart';
import 'package:flutter_start/http/base_dio.dart';
import 'package:flutter_start/http/models/file_model.dart';

class FileUploadService {
  Future<FileModel> uploadFile(String filePath, String mimeType) async {
    try {
      // Build FormData manually
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          filePath,
          contentType: DioMediaType.parse(mimeType),
        ),
      });

      // Calls BaseDio directly — no Retrofit needed
      return BaseDio.postMultipart(
        'files/upload-file',
        formData: formData,
        fromJson: (data) => FileModel.fromJson(data),
      );
    } on DioException catch (e) {
      throw Exception('Failed to upload file: ${e.message}');
    }
  }
}
