import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

String? generateConversationId(String? propertyId) {
  return 'property_' +
      (propertyId ?? 'default') +
      '_audio_' +
      DateTime.now().millisecondsSinceEpoch.toString();
}

String stringToImagePath(String image) {
  return image;
}

List<String> listStringToImage(List<String> stringList) {
  return stringList.map((str) {
    return stringToImagePath(str);
  }).toList();
}
