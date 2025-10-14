import '/backend/backend.dart';
import '/components/review_services/review_services_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'booking_details_widget.dart' show BookingDetailsWidget;
import 'package:flutter/material.dart';

class BookingDetailsModel extends FlutterFlowModel<BookingDetailsWidget> {
  ///  Local state fields for this page.

  String selectedCategory = '0';

  ///  State fields for stateful widgets in this page.

  // Models for ReviewServices dynamic component.
  late FlutterFlowDynamicModels<ReviewServicesModel> reviewServicesModels;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ChatsRecord? chatsCopy;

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
