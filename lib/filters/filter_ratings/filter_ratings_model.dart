import '/filters/ratings/ratings_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'filter_ratings_widget.dart' show FilterRatingsWidget;
import 'package:flutter/material.dart';

class FilterRatingsModel extends FlutterFlowModel<FilterRatingsWidget> {
  ///  State fields for stateful widgets in this component.

  // Models for Ratings dynamic component.
  late FlutterFlowDynamicModels<RatingsModel> ratingsModels;

  @override
  void initState(BuildContext context) {
    ratingsModels = FlutterFlowDynamicModels(() => RatingsModel());
  }

  @override
  void dispose() {
    ratingsModels.dispose();
  }
}
