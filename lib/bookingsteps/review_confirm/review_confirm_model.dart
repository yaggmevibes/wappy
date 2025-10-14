import '/components/review_services/review_services_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'review_confirm_widget.dart' show ReviewConfirmWidget;
import 'package:flutter/material.dart';

class ReviewConfirmModel extends FlutterFlowModel<ReviewConfirmWidget> {
  ///  Local state fields for this page.

  String selectedCategory = '0';

  ///  State fields for stateful widgets in this page.

  // Models for ReviewServices dynamic component.
  late FlutterFlowDynamicModels<ReviewServicesModel> reviewServicesModels;
  // State field(s) for Notes widget.
  FocusNode? notesFocusNode;
  TextEditingController? notesTextController;
  String? Function(BuildContext, String?)? notesTextControllerValidator;

  @override
  void initState(BuildContext context) {
    reviewServicesModels =
        FlutterFlowDynamicModels(() => ReviewServicesModel());
  }

  @override
  void dispose() {
    reviewServicesModels.dispose();
    notesFocusNode?.dispose();
    notesTextController?.dispose();
  }
}
