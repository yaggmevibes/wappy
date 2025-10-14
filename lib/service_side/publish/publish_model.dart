import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'publish_widget.dart' show PublishWidget;
import 'package:flutter/material.dart';

class PublishModel extends FlutterFlowModel<PublishWidget> {
  ///  Local state fields for this component.

  int? index = 0;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  SalonsRecord? salon;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ServicesRecord? services;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  TeamRecord? teams;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
