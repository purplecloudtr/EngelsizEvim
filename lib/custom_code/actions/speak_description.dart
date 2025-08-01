// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter_tts/flutter_tts.dart';

Future<void> speakDescription(String text) async {
  FlutterTts flutterTts = FlutterTts();
  // Tercih edilen dil ve ses ayarları
  await flutterTts.setLanguage("tr-TR"); // Örneğin Türkçe için tr-TR
  await flutterTts.setSpeechRate(1.0); // Konuşma hızı (1.0 normal hız)
  await flutterTts.setPitch(1.0); // Ses tonu (1.0 varsayılan)
  // Metni seslendir
  await flutterTts.speak(text);
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
