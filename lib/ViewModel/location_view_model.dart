
import 'package:flutter/material.dart';

class LocationViewModel  extends ChangeNotifier{

  double? longitude = 11.575772743358508;
  double? latitude = 104.88931112099063;
  double? raduis = 100;

  void changeLocationTracking(double? long, double? lat){
    longitude = long;
    latitude = lat;
    notifyListeners();
  }
  void changeLocationRaduis(double? rd){
    raduis = rd;
    notifyListeners();
  }


}