import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'publish_model.dart';
export 'publish_model.dart';

class PublishWidget extends StatefulWidget {
  const PublishWidget({super.key});

  @override
  State<PublishWidget> createState() => _PublishWidgetState();
}

class _PublishWidgetState extends State<PublishWidget> {
  late PublishModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PublishModel());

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

    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Container(
        width: MediaQuery.sizeOf(context).width * 0.85,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).whiteSecondary,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                FFLocalizations.of(context).getText(
                  'r1yecc5h' /* Publish */,
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).primaryText,
                      fontSize: 20.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w600,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
              ),
              Text(
                FFLocalizations.of(context).getText(
                  '9554t2td' /* Are you sure you want to publi... */,
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.poppins(
                        fontWeight: FontWeight.normal,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).secondaryText,
                      fontSize: 15.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.normal,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: FFButtonWidget(
                        onPressed: () async {
                          Navigator.pop(context);
                        },
                        text: FFLocalizations.of(context).getText(
                          'tjfy4t6t' /* Cancel */,
                        ),
                        options: FFButtonOptions(
                          width: 120.0,
                          height: 45.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color: FlutterFlowTheme.of(context).trans,
                          textStyle: FlutterFlowTheme.of(context)
                              .titleSmall
                              .override(
                                font: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).primaryText,
                                fontSize: 15.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w500,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                          elevation: 0.0,
                          borderRadius: BorderRadius.circular(8.0),
                          hoverColor:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                      ),
                    ),
                    Expanded(
                      child: FFButtonWidget(
                        onPressed: () async {
                          var salonsRecordReference =
                              SalonsRecord.collection.doc();
                          await salonsRecordReference.set({
                            ...createSalonsRecordData(
                              salonName: FFAppState().SalonName,
                              salonDescription: FFAppState().SalonDescription,
                              salonLocation: FFAppState().salonLocation,
                              salonType: FFAppState().selectedSalonType,
                              salonOwnerRef: currentUserReference,
                              minPrice: FFAppState()
                                  .SERVICES
                                  .sortedList(
                                      keyOf: (e) => e.servicePrice, desc: false)
                                  .firstOrNull
                                  ?.servicePrice,
                            ),
                            ...mapToFirestore(
                              {
                                'salon_images':
                                    FFAppState().uploadedImagesSalon,
                                'salon_workHours':
                                    getWorkHoursListFirestoreData(
                                  FFAppState().workHours,
                                ),
                              },
                            ),
                          });
                          _model.salon = SalonsRecord.getDocumentFromData({
                            ...createSalonsRecordData(
                              salonName: FFAppState().SalonName,
                              salonDescription: FFAppState().SalonDescription,
                              salonLocation: FFAppState().salonLocation,
                              salonType: FFAppState().selectedSalonType,
                              salonOwnerRef: currentUserReference,
                              minPrice: FFAppState()
                                  .SERVICES
                                  .sortedList(
                                      keyOf: (e) => e.servicePrice, desc: false)
                                  .firstOrNull
                                  ?.servicePrice,
                            ),
                            ...mapToFirestore(
                              {
                                'salon_images':
                                    FFAppState().uploadedImagesSalon,
                                'salon_workHours':
                                    getWorkHoursListFirestoreData(
                                  FFAppState().workHours,
                                ),
                              },
                            ),
                          }, salonsRecordReference);

                          context.pushNamed(SalonCreatedWidget.routeName);

                          while (FFAppState().SERVICES.length > 0) {
                            var servicesRecordReference =
                                ServicesRecord.createDoc(
                                    _model.salon!.reference);
                            await servicesRecordReference
                                .set(createServicesRecordData(
                              serviceName: FFAppState()
                                  .SERVICES
                                  .firstOrNull
                                  ?.serviceName,
                              servicePrice: FFAppState()
                                  .SERVICES
                                  .firstOrNull
                                  ?.servicePrice,
                              serviceDuration: FFAppState()
                                  .SERVICES
                                  .firstOrNull
                                  ?.serviceDuration,
                              serviceCategory: FFAppState()
                                  .SERVICES
                                  .firstOrNull
                                  ?.serviceCategory,
                            ));
                            _model.services =
                                ServicesRecord.getDocumentFromData(
                                    createServicesRecordData(
                                      serviceName: FFAppState()
                                          .SERVICES
                                          .firstOrNull
                                          ?.serviceName,
                                      servicePrice: FFAppState()
                                          .SERVICES
                                          .firstOrNull
                                          ?.servicePrice,
                                      serviceDuration: FFAppState()
                                          .SERVICES
                                          .firstOrNull
                                          ?.serviceDuration,
                                      serviceCategory: FFAppState()
                                          .SERVICES
                                          .firstOrNull
                                          ?.serviceCategory,
                                    ),
                                    servicesRecordReference);
                            FFAppState().removeAtIndexFromSERVICES(0);
                            safeSetState(() {});
                          }
                          while (FFAppState().TEAM.length > 0) {
                            var teamRecordReference =
                                TeamRecord.createDoc(_model.salon!.reference);
                            await teamRecordReference.set(createTeamRecordData(
                              name: FFAppState().TEAM.firstOrNull?.name,
                              position: FFAppState().TEAM.firstOrNull?.position,
                              image: FFAppState().TEAM.firstOrNull?.image,
                            ));
                            _model.teams = TeamRecord.getDocumentFromData(
                                createTeamRecordData(
                                  name: FFAppState().TEAM.firstOrNull?.name,
                                  position:
                                      FFAppState().TEAM.firstOrNull?.position,
                                  image: FFAppState().TEAM.firstOrNull?.image,
                                ),
                                teamRecordReference);
                            FFAppState().removeAtIndexFromTEAM(0);
                            safeSetState(() {});
                          }

                          await currentUserReference!
                              .update(createUsersRecordData(
                            role: 'Seller',
                            salonRef: _model.salon?.reference,
                          ));
                          FFAppState().selectedHour = '';
                          FFAppState().SERVICES = [];
                          FFAppState().TEAM = [];
                          FFAppState().SalonName = '';
                          FFAppState().uploadedImagesSalon = [];
                          FFAppState().salonLocation = '';
                          FFAppState().SalonDescription = '';
                          FFAppState().selectedSalonType = '';
                          safeSetState(() {});

                          safeSetState(() {});
                        },
                        text: FFLocalizations.of(context).getText(
                          'v24646ly' /* Publish */,
                        ),
                        options: FFButtonOptions(
                          width: 120.0,
                          height: 45.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color:
                              FlutterFlowTheme.of(context).secondaryAndPrimary,
                          textStyle:
                              FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .primaryAndWhite,
                                    fontSize: 15.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                          elevation: 0.0,
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                    ),
                  ].divide(SizedBox(width: 10.0)),
                ),
              ),
            ].divide(SizedBox(height: 10.0)),
          ),
        ),
      ),
    );
  }
}
