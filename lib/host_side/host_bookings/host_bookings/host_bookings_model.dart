import '/components/host_notifications/host_notifications_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/host_side/host_booking_card/host_booking_card_widget.dart';
import '/host_side/host_navbar/host_navbar_widget.dart';
import '/index.dart';
import 'host_bookings_widget.dart' show HostBookingsWidget;
import 'package:flutter/material.dart';

class HostBookingsModel extends FlutterFlowModel<HostBookingsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for HostNotifications component.
  late HostNotificationsModel hostNotificationsModel;
  // Models for HostBookingCard dynamic component.
  late FlutterFlowDynamicModels<HostBookingCardModel> hostBookingCardModels;
  // Model for HostNavbar component.
  late HostNavbarModel hostNavbarModel;

  @override
  void initState(BuildContext context) {
    hostNotificationsModel =
        createModel(context, () => HostNotificationsModel());
    hostBookingCardModels =
        FlutterFlowDynamicModels(() => HostBookingCardModel());
    hostNavbarModel = createModel(context, () => HostNavbarModel());
  }

  @override
  void dispose() {
    hostNotificationsModel.dispose();
    hostBookingCardModels.dispose();
    hostNavbarModel.dispose();
  }
}
