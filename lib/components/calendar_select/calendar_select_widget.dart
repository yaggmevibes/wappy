import '/components/daytext/daytext_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'calendar_select_model.dart';
export 'calendar_select_model.dart';

class CalendarSelectWidget extends StatefulWidget {
  const CalendarSelectWidget({
    super.key,
    required this.inputDate,
    this.onSelectDateAction,
    this.initialSelectedDate,
  });

  final DateTime? inputDate;
  final Future Function(DateTime? selectedDate)? onSelectDateAction;
  final DateTime? initialSelectedDate;

  @override
  State<CalendarSelectWidget> createState() => _CalendarSelectWidgetState();
}

class _CalendarSelectWidgetState extends State<CalendarSelectWidget> {
  late CalendarSelectModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CalendarSelectModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.inputDate = widget.inputDate;
      safeSetState(() {});
      if (widget.initialSelectedDate != null) {
        _model.selectedDate = widget.initialSelectedDate;
        safeSetState(() {});
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FlutterFlowIconButton(
                    borderColor: Colors.transparent,
                    borderRadius: 30.0,
                    buttonSize: 45.0,
                    icon: Icon(
                      FFIcons.kchevronLeft,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 30.0,
                    ),
                    onPressed: () async {
                      _model.inputDate =
                          functions.getLastMonthDateTime(_model.inputDate!);
                      safeSetState(() {});
                    },
                  ),
                  Text(
                    '${dateTimeFormat(
                      "MMMM",
                      dateTimeFromSecondsSinceEpoch(valueOrDefault<int>(
                        _model.inputDate?.secondsSinceEpoch,
                        0,
                      )),
                      locale: FFLocalizations.of(context).languageCode,
                    )}, ${dateTimeFormat(
                      "y",
                      _model.inputDate,
                      locale: FFLocalizations.of(context).languageCode,
                    )}',
                    style: FlutterFlowTheme.of(context).labelLarge.override(
                          font: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primaryText,
                          fontSize: 15.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelLarge.fontStyle,
                        ),
                  ),
                  FlutterFlowIconButton(
                    borderColor: Colors.transparent,
                    borderRadius: 30.0,
                    buttonSize: 45.0,
                    icon: Icon(
                      FFIcons.kchevronRight,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 30.0,
                    ),
                    onPressed: () async {
                      _model.inputDate =
                          functions.getNextMonthDateTime(_model.inputDate!);
                      safeSetState(() {});
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(25.0, 10.0, 25.0, 10.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  wrapWithModel(
                    model: _model.daytextModel1,
                    updateCallback: () => safeSetState(() {}),
                    child: DaytextWidget(
                      day: 'Mon',
                    ),
                  ),
                  wrapWithModel(
                    model: _model.daytextModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: DaytextWidget(
                      day: 'Tue',
                    ),
                  ),
                  wrapWithModel(
                    model: _model.daytextModel3,
                    updateCallback: () => safeSetState(() {}),
                    child: DaytextWidget(
                      day: 'Wed',
                    ),
                  ),
                  wrapWithModel(
                    model: _model.daytextModel4,
                    updateCallback: () => safeSetState(() {}),
                    child: DaytextWidget(
                      day: 'Thu',
                    ),
                  ),
                  wrapWithModel(
                    model: _model.daytextModel5,
                    updateCallback: () => safeSetState(() {}),
                    child: DaytextWidget(
                      day: 'Fri',
                    ),
                  ),
                  wrapWithModel(
                    model: _model.daytextModel6,
                    updateCallback: () => safeSetState(() {}),
                    child: DaytextWidget(
                      day: 'Sat',
                    ),
                  ),
                  wrapWithModel(
                    model: _model.daytextModel7,
                    updateCallback: () => safeSetState(() {}),
                    child: DaytextWidget(
                      day: 'Sun',
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
              child: Builder(
                builder: (context) {
                  final calendar =
                      functions.getCalendarForMonth(_model.inputDate!).toList();

                  return GridView.builder(
                    padding: EdgeInsets.zero,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7,
                      crossAxisSpacing: 2.0,
                      mainAxisSpacing: 2.0,
                      childAspectRatio: 1.0,
                    ),
                    primary: false,
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: calendar.length,
                    itemBuilder: (context, calendarIndex) {
                      final calendarItem = calendar[calendarIndex];
                      return InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.selectedDate = calendarItem.calendarDate;
                          safeSetState(() {});
                          FFAppState().selectedDateReschedule =
                              calendarItem.calendarDate;
                          safeSetState(() {});
                          await widget.onSelectDateAction?.call(
                            _model.selectedDate,
                          );
                        },
                        child: Container(
                          width: 30.0,
                          height: 30.0,
                          decoration: BoxDecoration(
                            color: dateTimeFormat(
                                      "d/M/y",
                                      calendarItem.calendarDate,
                                      locale: FFLocalizations.of(context)
                                          .languageCode,
                                    ) ==
                                    dateTimeFormat(
                                      "d/M/y",
                                      _model.selectedDate,
                                      locale: FFLocalizations.of(context)
                                          .languageCode,
                                    )
                                ? FlutterFlowTheme.of(context).primary
                                : FlutterFlowTheme.of(context).trans,
                            borderRadius: BorderRadius.circular(10.0),
                            border: Border.all(
                              color: dateTimeFormat(
                                        "d/M/y",
                                        calendarItem.calendarDate,
                                        locale: FFLocalizations.of(context)
                                            .languageCode,
                                      ) ==
                                      dateTimeFormat(
                                        "d/M/y",
                                        getCurrentTimestamp,
                                        locale: FFLocalizations.of(context)
                                            .languageCode,
                                      )
                                  ? FlutterFlowTheme.of(context).primary
                                  : FlutterFlowTheme.of(context).trans,
                              width: 0.5,
                            ),
                          ),
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Text(
                            dateTimeFormat(
                              "d",
                              dateTimeFromSecondsSinceEpoch(valueOrDefault<int>(
                                calendarItem.calendarDate?.secondsSinceEpoch,
                                0,
                              )),
                              locale: FFLocalizations.of(context).languageCode,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .labelLarge
                                .override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .fontStyle,
                                  ),
                                  color: (calendarItem.isPreviousMonth ==
                                              true) ||
                                          (calendarItem.isNextMonth == true)
                                      ? (dateTimeFormat(
                                                "d/M/y",
                                                calendarItem.calendarDate,
                                                locale:
                                                    FFLocalizations.of(context)
                                                        .languageCode,
                                              ) ==
                                              dateTimeFormat(
                                                "d/M/y",
                                                _model.selectedDate,
                                                locale:
                                                    FFLocalizations.of(context)
                                                        .languageCode,
                                              )
                                          ? FlutterFlowTheme.of(context)
                                              .primaryText
                                          : FlutterFlowTheme.of(context)
                                              .secondaryText)
                                      : (dateTimeFormat(
                                                "d/M/y",
                                                calendarItem.calendarDate,
                                                locale:
                                                    FFLocalizations.of(context)
                                                        .languageCode,
                                              ) ==
                                              dateTimeFormat(
                                                "d/M/y",
                                                _model.selectedDate,
                                                locale:
                                                    FFLocalizations.of(context)
                                                        .languageCode,
                                              )
                                          ? FlutterFlowTheme.of(context).info
                                          : FlutterFlowTheme.of(context)
                                              .secondaryText),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelLarge
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelLarge
                                      .fontStyle,
                                  lineHeight: 1.1,
                                ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ].addToStart(SizedBox(height: 16.0)),
        ),
      ),
    );
  }
}
