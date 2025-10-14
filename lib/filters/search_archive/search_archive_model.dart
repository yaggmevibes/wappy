import '/components/salons_card/salons_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'search_archive_widget.dart' show SearchArchiveWidget;
import 'package:flutter/material.dart';

class SearchArchiveModel extends FlutterFlowModel<SearchArchiveWidget> {
  ///  State fields for stateful widgets in this page.

  // Models for SalonsCard dynamic component.
  late FlutterFlowDynamicModels<SalonsCardModel> salonsCardModels;

  @override
  void initState(BuildContext context) {
    salonsCardModels = FlutterFlowDynamicModels(() => SalonsCardModel());
  }

  @override
  void dispose() {
    salonsCardModels.dispose();
  }
}
