import '/components/navbar/navbar_widget.dart';
import '/components/upcoming_booking/upcoming_booking_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profile_widget.dart' show ProfileWidget;
import 'package:flutter/material.dart';

class ProfileModel extends FlutterFlowModel<ProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // Models for UpcomingBooking dynamic component.
  late FlutterFlowDynamicModels<UpcomingBookingModel> upcomingBookingModels;
  // Model for Navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    upcomingBookingModels =
        FlutterFlowDynamicModels(() => UpcomingBookingModel());
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    upcomingBookingModels.dispose();
    navbarModel.dispose();
  }
}
