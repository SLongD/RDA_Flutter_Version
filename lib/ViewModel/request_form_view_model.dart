
import 'package:flutter/material.dart';


class RequestFormViewModel extends ChangeNotifier {
  String? selectedCategory;
  DateTime? startDate;
  DateTime? endDate;
  String? selectedShift = '';

  final TextEditingController reasonController = TextEditingController();
  bool isMenuOpen = false;

  String? selectedClass;
  String? selectedStatus;
  String? selectedMonth;
  String? statusSelected;
  String? selectDateType;
  

  List<String> classCategories = [
    "PVH",
    "BTB",
    "SM",
    "PP",
    "KPS"
  ];
  List<String> statusCategories = [
    "Check-In",
    "Late",
    "Miss Scan",
    "Permission",
    "Leave Early"
  ];
  List<String> monthCategories = [
    "January", "Februray", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"
  ];

  void updateClass(String value) {
    selectedClass = value;
    notifyListeners();
  }

  void updateStatus(String value) {
    selectedStatus = value;
    notifyListeners();
  }

  void updateMonth(String value) {
    selectedMonth = value;
    notifyListeners();
  }

  final List<String> categories = [
    "Annual Leave",
    "Sick Leave",
    "Special Leave"
  ];

  final List<String> status = [
    "Approved",
    "Pending",
    "Rejected"
  ];

  final List<String> dateType = [
    "Weekend",
    "Week Day"
  ];

  void updateStatusAdmin(String? value){
    statusSelected = value;
    notifyListeners();
  }

  void updateDateType(String? value){
    selectDateType = value;
    notifyListeners();
  }

  void updateCategory(String? value) {
    selectedCategory = value;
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