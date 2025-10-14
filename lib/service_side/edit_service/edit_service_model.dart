import '/flutter_flow/flutter_flow_util.dart';
import 'edit_service_widget.dart' show EditServiceWidget;
import 'package:flutter/material.dart';

class EditServiceModel extends FlutterFlowModel<EditServiceWidget> {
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
