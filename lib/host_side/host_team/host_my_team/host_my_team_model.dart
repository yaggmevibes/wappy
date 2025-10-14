import '/flutter_flow/flutter_flow_util.dart';
import '/host_side/host_team/host_team_card/host_team_card_widget.dart';
import 'host_my_team_widget.dart' show HostMyTeamWidget;
import 'package:flutter/material.dart';

class HostMyTeamModel extends FlutterFlowModel<HostMyTeamWidget> {
  ///  State fields for stateful widgets in this page.

  // Models for HostTeamCard dynamic component.
  late FlutterFlowDynamicModels<HostTeamCardModel> hostTeamCardModels;

  @override
  void initState(BuildContext context) {
    hostTeamCardModels = FlutterFlowDynamicModels(() => HostTeamCardModel());
  }

  @override
  void dispose() {
    hostTeamCardModels.dispose();
  }
}
