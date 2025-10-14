import '/components/host_notifications/host_notifications_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/host_side/host_navbar/host_navbar_widget.dart';
import '/host_side/host_reviews/host_review_card/host_review_card_widget.dart';
import '/host_side/upcoming_client_bookings/upcoming_client_bookings_widget.dart';
import '/index.dart';
import 'host_home_page_widget.dart' show HostHomePageWidget;
import 'package:flutter/material.dart';

class HostHomePageModel extends FlutterFlowModel<HostHomePageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for HostNotifications component.
  late HostNotificationsModel hostNotificationsModel;
  // Models for UpcomingClientBookings dynamic component.
  late FlutterFlowDynamicModels<UpcomingClientBookingsModel>
      upcomingClientBookingsModels;
  // Models for HostReviewCard dynamic component.
  late FlutterFlowDynamicModels<HostReviewCardModel> hostReviewCardModels;
  // Model for HostNavbar component.
  late HostNavbarModel hostNavbarModel;

  @override
  void initState(BuildContext context) {
    hostNotificationsModel =
        createModel(context, () => HostNotificationsModel());
    upcomingClientBookingsModels =
        FlutterFlowDynamicModels(() => UpcomingClientBookingsModel());
    hostReviewCardModels =
        FlutterFlowDynamicModels(() => HostReviewCardModel());
    hostNavbarModel = createModel(context, () => HostNavbarModel());
  }

  @override
  void dispose() {
    hostNotificationsModel.dispose();
    upcomingClientBookingsModels.dispose();
    hostReviewCardModels.dispose();
    hostNavbarModel.dispose();
  }
}
