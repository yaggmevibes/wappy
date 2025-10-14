import '/components/daytext/daytext_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'calendar_select_widget.dart' show CalendarSelectWidget;
import 'package:flutter/material.dart';

class CalendarSelectModel extends FlutterFlowModel<CalendarSelectWidget> {
  ///  Local state fields for this component.

  DateTime? inputDate;

  DateTime? selectedDate;

  ///  State fields for stateful widgets in this component.

  // Model for Daytext component.
  late DaytextModel daytextModel1;
  // Model for Daytext component.
  late DaytextModel daytextModel2;
  // Model for Daytext component.
  late DaytextModel daytextModel3;
  // Model for Daytext component.
  late DaytextModel daytextModel4;
  // Model for Daytext component.
  late DaytextModel daytextModel5;
  // Model for Daytext component.
  late DaytextModel daytextModel6;
  // Model for Daytext component.
  late DaytextModel daytextModel7;

  @override
  void initState(BuildContext context) {
    daytextModel1 = createModel(context, () => DaytextModel());
    daytextModel2 = createModel(context, () => DaytextModel());
    daytextModel3 = createModel(context, () => DaytextModel());
    daytextModel4 = createModel(context, () => DaytextModel());
    daytextModel5 = createModel(context, () => DaytextModel());
    daytextModel6 = createModel(context, () => DaytextModel());
    daytextModel7 = createModel(context, () => DaytextModel());
  }

  @override
  void dispose() {
    daytextModel1.dispose();
    daytextModel2.dispose();
    daytextModel3.dispose();
    daytextModel4.dispose();
    daytextModel5.dispose();
    daytextModel6.dispose();
    daytextModel7.dispose();
  }
}
