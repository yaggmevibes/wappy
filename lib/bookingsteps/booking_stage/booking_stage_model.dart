import '/components/experts_card/experts_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'booking_stage_widget.dart' show BookingStageWidget;
import 'package:flutter/material.dart';

class BookingStageModel extends FlutterFlowModel<BookingStageWidget> {
  ///  Local state fields for this page.

  String selectedCategory = '0';

  ///  State fields for stateful widgets in this page.

  // Models for ExpertsCard dynamic component.
  late FlutterFlowDynamicModels<ExpertsCardModel> expertsCardModels;

  @override
  void initState(BuildContext context) {
    expertsCardModels = FlutterFlowDynamicModels(() => ExpertsCardModel());
  }

  @override
  void dispose() {
    expertsCardModels.dispose();
  }
}
