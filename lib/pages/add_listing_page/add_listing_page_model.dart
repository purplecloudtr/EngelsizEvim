import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'add_listing_page_widget.dart' show AddListingPageWidget;
import 'package:flutter/material.dart';

class AddListingPageModel extends FlutterFlowModel<AddListingPageWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadMediaIlan = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadMediaIlan = [];
  List<String> uploadedFileUrls_uploadMediaIlan = [];

  // Stores action output result for [Backend Call - Create Document] action in IconButton widget.
  ListingsIlanListRecord? listingsIlanlistBackendAction;
  // Stores action output result for [AI Agent - Send Message to AudioDescription] action in IconButton widget.
  String? sesliBetim;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
