import 'dart:async';

import 'package:flutter/material.dart';

class SidebarXController extends ChangeNotifier {
  SidebarXController({
    required int selectedIndex,
     String? selectedRoute,
    bool? extended,
  }) :_selectedRoute = selectedRoute,
        _selectedIndex = selectedIndex {
    _setExtedned(extended ?? false);
  }

  int _selectedIndex;
  String? _selectedRoute;
  var _extended = false;

  final _extendedController = StreamController<bool>.broadcast();
  Stream<bool> get extendStream =>
      _extendedController.stream.asBroadcastStream();

  int get selectedIndex => _selectedIndex;
  String? get selectedRoute => _selectedRoute;
  void selectIndex(int val, {String? route}) {
    _selectedIndex = val;
    _selectedRoute = route;
    notifyListeners();
  }

  bool get extended => _extended;
  void setExtended(bool extended) {
    _extended = extended;
    _extendedController.add(extended);
    notifyListeners();
  }

  void toggleExtended() {
    _extended = !_extended;
    _extendedController.add(_extended);
    notifyListeners();
  }

  void _setExtedned(bool val) {
    _extended = val;
    notifyListeners();
  }

  @override
  void dispose() {
    _extendedController.close();
    super.dispose();
  }
}
