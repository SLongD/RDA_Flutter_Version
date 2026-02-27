
import 'package:flutter/material.dart';
import 'package:flutter_start/ViewModel/user_view_model.dart';
import 'package:flutter_start/http/models/file_model.dart';
import 'package:flutter_start/http/services/file_upload_service.dart';

class FileViewModel extends ChangeNotifier {
  final FileUploadService _fileUploadService;

  FileViewModel({FileUploadService? fileUploadService}): _fileUploadService = fileUploadService ?? FileUploadService();
  ViewState _state = ViewState.idle;
  FileModel? _uploadedFile;
  Payload? _payload;
  String? _errorMessage;

  ViewState get state => _state;
  FileModel? get uploadedFile => _uploadedFile;
  String? get errorMessage => _errorMessage;
  Payload? get payload => _payload;
  bool get isLoading => _state == ViewState.loading;

  Future<void> uploadFile(String filePath, String mimeType) async {
    _setState(ViewState.loading);
    try {
      _uploadedFile = await _fileUploadService.uploadFile(filePath, mimeType);
      _payload = _uploadedFile?.payload;
      _setState(ViewState.success);
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }
  }

  void _setState(ViewState state) {
    _state = state;
    notifyListeners();
  }
}