import '/flutter_flow/flutter_flow_util.dart';
import 'add_new_member_widget.dart' show AddNewMemberWidget;
import 'package:flutter/material.dart';

class AddNewMemberModel extends FlutterFlowModel<AddNewMemberWidget> {
  ///  State fields for stateful widgets in this component.

  bool isDataUploading_uploadDataTeamNew = false;
  FFUploadedFile uploadedLocalFile_uploadDataTeamNew =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataTeamNew = '';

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
