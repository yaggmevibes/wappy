import '/flutter_flow/flutter_flow_util.dart';
import '/host_side/host_services/host_service_card/host_service_card_widget.dart';
import 'host_services_widget.dart' show HostServicesWidget;
import 'package:flutter/material.dart';

class HostServicesModel extends FlutterFlowModel<HostServicesWidget> {
  ///  State fields for stateful widgets in this page.

  // Models for HostServiceCard dynamic component.
  late FlutterFlowDynamicModels<HostServiceCardModel> hostServiceCardModels;

  @override
  void initState(BuildContext context) {
    hostServiceCardModels =
        FlutterFlowDynamicModels(() => HostServiceCardModel());
  }

  @override
  void dispose() {
    hostServiceCardModels.dispose();
  }
}
