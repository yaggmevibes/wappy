import '/components/navbar/navbar_widget.dart';
import '/components/notification/notification_widget.dart';
import '/components/salons_card/salons_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'favorites_widget.dart' show FavoritesWidget;
import 'package:flutter/material.dart';

class FavoritesModel extends FlutterFlowModel<FavoritesWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Notification component.
  late NotificationModel notificationModel;
  // Models for SalonsCard dynamic component.
  late FlutterFlowDynamicModels<SalonsCardModel> salonsCardModels;
  // Model for Navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    notificationModel = createModel(context, () => NotificationModel());
    salonsCardModels = FlutterFlowDynamicModels(() => SalonsCardModel());
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    notificationModel.dispose();
    salonsCardModels.dispose();
    navbarModel.dispose();
  }
}
