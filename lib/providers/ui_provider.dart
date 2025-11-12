// providers/ui_provider.dart

import 'package:flutter/material.dart';

/// Manages the state of the collapsible sidebar across all pages.
class UiProvider extends ChangeNotifier {
  // 1. SET INITIAL STATE TO COLLAPSED (true)
  bool _isCollapsed = true; 

  bool get isCollapsed => _isCollapsed;

  void toggleCollapse() {
    _isCollapsed = !_isCollapsed;
    notifyListeners();
  }
  
  // 2. NEW METHOD: Force collapse state
  void collapse() {
    if (!_isCollapsed) {
      _isCollapsed = true;
      notifyListeners();
    }
  }
}