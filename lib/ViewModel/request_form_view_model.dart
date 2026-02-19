
import 'package:flutter/material.dart';


class RequestFormViewModel extends ChangeNotifier {
  String? selectedCategory;
  DateTime? startDate;
  DateTime? endDate;
  String? selectedShift = '';

  final TextEditingController reasonController = TextEditingController();
  bool isMenuOpen = false;

  final List<String> categories = [
    "Annual Leave",
    "Sick Leave",
    "Special Leave"
  ];


  void updateCategory(String? category) {
    selectedCategory = category;
    notifyListeners();
  }


  void updateStartDate(DateTime? date) {
    startDate = date;
    notifyListeners();
  }

  void updateEndDate(DateTime? date) {
    endDate = date;
    notifyListeners();
  }

  void updateShift(String? shift) {
    selectedShift = shift;
    notifyListeners();
  }

  void updateMenuOpen(bool isOpen) {
    isMenuOpen = isOpen;
    notifyListeners();
  }

}