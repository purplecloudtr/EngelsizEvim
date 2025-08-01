import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _isFavorite = prefs.getBool('ff_isFavorite') ?? _isFavorite;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  /// Favroilere ekle
  bool _isFavorite = false;
  bool get isFavorite => _isFavorite;
  set isFavorite(bool value) {
    _isFavorite = value;
    prefs.setBool('ff_isFavorite', value);
  }

  /// 	AI Agent yanıtını geçici olarak tutar
  String _accessibleDescription = '';
  String get accessibleDescription => _accessibleDescription;
  set accessibleDescription(String value) {
    _accessibleDescription = value;
  }

  List<String> _imagesAppState = [];
  List<String> get imagesAppState => _imagesAppState;
  set imagesAppState(List<String> value) {
    _imagesAppState = value;
  }

  void addToImagesAppState(String value) {
    imagesAppState.add(value);
  }

  void removeFromImagesAppState(String value) {
    imagesAppState.remove(value);
  }

  void removeAtIndexFromImagesAppState(int index) {
    imagesAppState.removeAt(index);
  }

  void updateImagesAppStateAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    imagesAppState[index] = updateFn(_imagesAppState[index]);
  }

  void insertAtIndexInImagesAppState(int index, String value) {
    imagesAppState.insert(index, value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
