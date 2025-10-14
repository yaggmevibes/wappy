import '/components/calendar_select/calendar_select_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'reschedule_widget.dart' show RescheduleWidget;
import 'package:flutter/material.dart';

class RescheduleModel extends FlutterFlowModel<RescheduleWidget> {
  ///  Local state fields for this page.

  DateTime? selectedDate;

  ///  State fields for stateful widgets in this page.

  // Model for CalendarSelect component.
  late CalendarSelectModel calendarSelectModel;

  @override
  void initState(BuildContext context) {
    calendarSelectModel = createModel(context, () => CalendarSelectModel());
  }

  @override
  void dispose() {
    calendarSelectModel.dispose();
  }
}
