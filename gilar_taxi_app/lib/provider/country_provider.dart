import 'package:flutter/material.dart';

class CountryProvider extends ChangeNotifier {
  String? _selectedCountry = 'Lbiza';

  String? get selectedCountry => _selectedCountry;

  void selectCountry(String country) {
    _selectedCountry = country;
    notifyListeners();
  }
}