import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'services_card_model.dart';
export 'services_card_model.dart';

class ServicesCardWidget extends StatefulWidget {
  const ServicesCardWidget({
    super.key,
    required this.serviceData,
  });

  final ServicesRecord? serviceData;

  @override
  State<ServicesCardWidget> createState() => _ServicesCardWidgetState();
}

class _ServicesCardWidgetState extends State<ServicesCardWidget> {
  late ServicesCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ServicesCardModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
        borderRadius: BorderRadius.circular(6.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).border,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(13.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: MediaQuery.sizeOf(context).width * 0.75,
                  decoration: BoxDecoration(),
                  child: Text(
                    valueOrDefault<String>(
                      widget.serviceData?.serviceName,
                      'Name',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          fontSize: 15.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Text(
                      valueOrDefault<String>(
                        widget.serviceData?.serviceDuration,
                        '20 mins',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).primaryText,
                            fontSize: 14.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ].divide(SizedBox(width: 5.0)),
                ),
                Text(
                  formatNumber(
                    widget.serviceData!.servicePrice,
                    formatType: FormatType.decimal,
                    decimalType: DecimalType.automatic,
                    currency: '',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primaryText,
                        fontSize: 15.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ].divide(SizedBox(height: 8.0)),
            ),
            Builder(
              builder: (context) {
                if (FFAppState()
                    .CART
                    .contains(widget.serviceData?.reference)) {
                  return FlutterFlowIconButton(
                    borderRadius: 6.0,
                    buttonSize: 30.0,
                    fillColor: FlutterFlowTheme.of(context).primary,
                    icon: Icon(
                      FFIcons.kcheck,
                      color: FlutterFlowTheme.of(context).info,
                      size: 15.0,
                    ),
                    onPressed: () async {
                      FFAppState().TotalSum = FFAppState().TotalSum +
                          (widget.serviceData!.servicePrice * -1);
                      FFAppState().updater = true;
                      FFAppState().totalHours = FFAppState().totalHours +
                          (functions.minutes(
                                  widget.serviceData!.serviceDuration) *
                              -1);
                      FFAppState()
                          .removeFromCART(widget.serviceData!.reference);
                      FFAppState().update(() {});
                    },
                  );
                } else {
                  return FlutterFlowIconButton(
                    borderRadius: 6.0,
                    buttonSize: 30.0,
                    fillColor: FlutterFlowTheme.of(context).border,
                    icon: Icon(
                      FFIcons.kplus,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 15.0,
                    ),
                    onPressed: () async {
                      FFAppState().TotalSum = FFAppState().TotalSum +
                          widget.serviceData!.servicePrice;
                      FFAppState().updater = true;
                      FFAppState().totalHours = FFAppState().totalHours +
                          functions
                              .durationToMinutes(
                                  widget.serviceData!.serviceDuration)
                              .toDouble();
                      FFAppState().addToCART(widget.serviceData!.reference);
                      FFAppState().update(() {});
                    },
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
