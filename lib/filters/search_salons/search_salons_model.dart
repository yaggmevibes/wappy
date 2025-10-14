import '/backend/backend.dart';
import '/components/salons_card/salons_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'search_salons_widget.dart' show SearchSalonsWidget;
import 'package:flutter/material.dart';

class SearchSalonsModel extends FlutterFlowModel<SearchSalonsWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;
  List<SalonsRecord> simpleSearchResults = [];
  // Models for SalonsCard dynamic component.
  late FlutterFlowDynamicModels<SalonsCardModel> salonsCardModels;

  @override
  void initState(BuildContext context) {
    salonsCardModels = FlutterFlowDynamicModels(() => SalonsCardModel());
  }

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();

    salonsCardModels.dispose();
  }
}
