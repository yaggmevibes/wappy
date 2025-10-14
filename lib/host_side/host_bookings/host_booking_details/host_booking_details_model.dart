import '/backend/backend.dart';
import '/components/review_services/review_services_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'host_booking_details_widget.dart' show HostBookingDetailsWidget;
import 'package:flutter/material.dart';

class HostBookingDetailsModel
    extends FlutterFlowModel<HostBookingDetailsWidget> {
  ///  Local state fields for this page.

  String selectedCategory = '0';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Create Document] action in IconButton widget.
  ChatsRecord? chatsCopy;
  // Models for ReviewServices dynamic component.
  late FlutterFlowDynamicModels<ReviewServicesModel> reviewServicesModels;

  @override
  void initState(BuildContext context) {
    reviewServicesModels =
        FlutterFlowDynamicModels(() => ReviewServicesModel());
  }

  @override
  void dispose() {
    reviewServicesModels.dispose();
  }
}
