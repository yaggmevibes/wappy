import '/flutter_flow/flutter_flow_util.dart';
import '/host_side/host_navbar/host_navbar_widget.dart';
import '/index.dart';
import 'host_profile_widget.dart' show HostProfileWidget;
import 'package:flutter/material.dart';

class HostProfileModel extends FlutterFlowModel<HostProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for HostNavbar component.
  late HostNavbarModel hostNavbarModel;

  @override
  void initState(BuildContext context) {
    hostNavbarModel = createModel(context, () => HostNavbarModel());
  }

  @override
  void dispose() {
    hostNavbarModel.dispose();
  }
}
