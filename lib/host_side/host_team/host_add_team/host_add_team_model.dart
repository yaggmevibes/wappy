import '/flutter_flow/flutter_flow_util.dart';
import 'host_add_team_widget.dart' show HostAddTeamWidget;
import 'package:flutter/material.dart';

class HostAddTeamModel extends FlutterFlowModel<HostAddTeamWidget> {
  ///  State fields for stateful widgets in this component.

  bool isDataUploading_uploadDataTeamNewHost = false;
  FFUploadedFile uploadedLocalFile_uploadDataTeamNewHost =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataTeamNewHost = '';

  // State field(s) for NameNewmember widget.
  FocusNode? nameNewmemberFocusNode;
  TextEditingController? nameNewmemberTextController;
  String? Function(BuildContext, String?)? nameNewmemberTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameNewmemberFocusNode?.dispose();
    nameNewmemberTextController?.dispose();
  }
}
