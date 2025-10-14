import '/flutter_flow/flutter_flow_util.dart';
import 'host_add_service_widget.dart' show HostAddServiceWidget;
import 'package:flutter/material.dart';

class HostAddServiceModel extends FlutterFlowModel<HostAddServiceWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for ServiceName widget.
  FocusNode? serviceNameFocusNode;
  TextEditingController? serviceNameTextController;
  String? Function(BuildContext, String?)? serviceNameTextControllerValidator;
  // State field(s) for ServicePrice widget.
  FocusNode? servicePriceFocusNode;
  TextEditingController? servicePriceTextController;
  String? Function(BuildContext, String?)? servicePriceTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    serviceNameFocusNode?.dispose();
    serviceNameTextController?.dispose();

    servicePriceFocusNode?.dispose();
    servicePriceTextController?.dispose();
  }
}
