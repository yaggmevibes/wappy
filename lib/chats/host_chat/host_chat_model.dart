import '/chats/host_chat_card/host_chat_card_widget.dart';
import '/components/host_notifications/host_notifications_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/host_side/host_navbar/host_navbar_widget.dart';
import '/index.dart';
import 'host_chat_widget.dart' show HostChatWidget;
import 'package:flutter/material.dart';

class HostChatModel extends FlutterFlowModel<HostChatWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for HostNotifications component.
  late HostNotificationsModel hostNotificationsModel;
  // Models for HostChatCard dynamic component.
  late FlutterFlowDynamicModels<HostChatCardModel> hostChatCardModels;
  // Model for HostNavbar component.
  late HostNavbarModel hostNavbarModel;

  @override
  void initState(BuildContext context) {
    hostNotificationsModel =
        createModel(context, () => HostNotificationsModel());
    hostChatCardModels = FlutterFlowDynamicModels(() => HostChatCardModel());
    hostNavbarModel = createModel(context, () => HostNavbarModel());
  }

  @override
  void dispose() {
    hostNotificationsModel.dispose();
    hostChatCardModels.dispose();
    hostNavbarModel.dispose();
  }
}
