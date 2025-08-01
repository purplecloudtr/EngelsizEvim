import '/flutter_flow/flutter_flow_util.dart';
import 'listing_detail_page_widget.dart' show ListingDetailPageWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class ListingDetailPageModel extends FlutterFlowModel<ListingDetailPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 1;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
