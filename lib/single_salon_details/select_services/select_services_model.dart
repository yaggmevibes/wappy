import '/backend/backend.dart';
import '/components/services_card/services_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'select_services_widget.dart' show SelectServicesWidget;
import 'package:flutter/material.dart';

class SelectServicesModel extends FlutterFlowModel<SelectServicesWidget> {
  ///  Local state fields for this page.

  String selectedCategory = '0';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in SelectServices widget.
  List<ServicesRecord>? serviceCategories;
  // Models for ServicesCard dynamic component.
  late FlutterFlowDynamicModels<ServicesCardModel> servicesCardModels;

  @override
  void initState(BuildContext context) {
    servicesCardModels = FlutterFlowDynamicModels(() => ServicesCardModel());
  }

  @override
  void dispose() {
    servicesCardModels.dispose();
  }
}
