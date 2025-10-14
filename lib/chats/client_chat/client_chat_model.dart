import '/chats/client_chat_card/client_chat_card_widget.dart';
import '/components/navbar/navbar_widget.dart';
import '/components/notification/notification_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'client_chat_widget.dart' show ClientChatWidget;
import 'package:flutter/material.dart';

class ClientChatModel extends FlutterFlowModel<ClientChatWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Notification component.
  late NotificationModel notificationModel;
  // Models for ClientChatCard dynamic component.
  late FlutterFlowDynamicModels<ClientChatCardModel> clientChatCardModels;
  // Model for Navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    notificationModel = createModel(context, () => NotificationModel());
    clientChatCardModels =
        FlutterFlowDynamicModels(() => ClientChatCardModel());
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    notificationModel.dispose();
    clientChatCardModels.dispose();
    navbarModel.dispose();
  }
}
