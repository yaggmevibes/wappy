import '/flutter_flow/flutter_flow_util.dart';
import 'review_widget.dart' show ReviewWidget;
import 'package:flutter/material.dart';

class ReviewModel extends FlutterFlowModel<ReviewWidget> {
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
