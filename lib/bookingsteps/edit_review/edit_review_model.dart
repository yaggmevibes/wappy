import '/flutter_flow/flutter_flow_util.dart';
import 'edit_review_widget.dart' show EditReviewWidget;
import 'package:flutter/material.dart';

class EditReviewModel extends FlutterFlowModel<EditReviewWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for RatingBar widget.
  double? ratingBarValue;
  // State field(s) for Leavereview widget.
  FocusNode? leavereviewFocusNode;
  TextEditingController? leavereviewTextController;
  String? Function(BuildContext, String?)? leavereviewTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    leavereviewFocusNode?.dispose();
    leavereviewTextController?.dispose();
  }
}
