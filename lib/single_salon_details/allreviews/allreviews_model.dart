import '/flutter_flow/flutter_flow_util.dart';
import '/single_salon_details/review_card/review_card_widget.dart';
import 'allreviews_widget.dart' show AllreviewsWidget;
import 'package:flutter/material.dart';

class AllreviewsModel extends FlutterFlowModel<AllreviewsWidget> {
  ///  State fields for stateful widgets in this page.

  // Models for ReviewCard dynamic component.
  late FlutterFlowDynamicModels<ReviewCardModel> reviewCardModels;

  @override
  void initState(BuildContext context) {
    reviewCardModels = FlutterFlowDynamicModels(() => ReviewCardModel());
  }

  @override
  void dispose() {
    reviewCardModels.dispose();
  }
}
