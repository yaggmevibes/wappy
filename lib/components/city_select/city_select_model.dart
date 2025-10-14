import '/flutter_flow/flutter_flow_util.dart';
import 'city_select_widget.dart' show CitySelectWidget;
import 'package:flutter/material.dart';

class CitySelectModel extends FlutterFlowModel<CitySelectWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for SearchCity widget.
  FocusNode? searchCityFocusNode;
  TextEditingController? searchCityTextController;
  String? Function(BuildContext, String?)? searchCityTextControllerValidator;
  List<String> simpleSearchResults = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchCityFocusNode?.dispose();
    searchCityTextController?.dispose();
  }
}
