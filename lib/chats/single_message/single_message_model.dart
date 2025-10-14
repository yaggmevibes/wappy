import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'single_message_widget.dart' show SingleMessageWidget;
import 'package:flutter/material.dart';

class SingleMessageModel extends FlutterFlowModel<SingleMessageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Message widget.
  FocusNode? messageFocusNode;
  TextEditingController? messageTextController;
  String? Function(BuildContext, String?)? messageTextControllerValidator;
  // Stores action output result for [Backend Call - Create Document] action in IconButton widget.
  MessagesRecord? chatsMessages;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    messageFocusNode?.dispose();
    messageTextController?.dispose();
  }
}
