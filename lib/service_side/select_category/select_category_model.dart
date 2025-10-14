import '/flutter_flow/flutter_flow_util.dart';
import 'select_category_widget.dart' show SelectCategoryWidget;
import 'package:flutter/material.dart';

class SelectCategoryModel extends FlutterFlowModel<SelectCategoryWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for SearchCategory widget.
  FocusNode? searchCategoryFocusNode;
  TextEditingController? searchCategoryTextController;
  String? Function(BuildContext, String?)?
      searchCategoryTextControllerValidator;
  List<String> simpleSearchResults = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchCategoryFocusNode?.dispose();
    searchCategoryTextController?.dispose();
  }
}
