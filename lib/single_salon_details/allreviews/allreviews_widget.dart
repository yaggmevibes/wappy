import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/single_salon_details/review_card/review_card_widget.dart';
import '/single_salon_details/review_cards_shimmer/review_cards_shimmer_widget.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'allreviews_model.dart';
export 'allreviews_model.dart';

class AllreviewsWidget extends StatefulWidget {
  const AllreviewsWidget({
    super.key,
    required this.salonData,
  });

  final SalonsRecord? salonData;

  static String routeName = 'Allreviews';
  static String routePath = '/allreviews';

  @override
  State<AllreviewsWidget> createState() => _AllreviewsWidgetState();
}

class _AllreviewsWidgetState extends State<AllreviewsWidget> {
  late AllreviewsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AllreviewsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ReviewsRecord>>(
      stream: queryReviewsRecord(
        parent: widget.salonData?.reference,
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }
        List<ReviewsRecord> allreviewsReviewsRecordList = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
              automaticallyImplyLeading: false,
              leading: Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: FlutterFlowIconButton(
                  borderRadius: 50.0,
                  buttonSize: 40.0,
                  fillColor: FlutterFlowTheme.of(context).primaryBackground,
                  icon: Icon(
                    FFIcons.karrowNarrowLeft,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 24.0,
                  ),
                  onPressed: () async {
                    context.safePop();
                  },
                ),
              ),
              title: Text(
                FFLocalizations.of(context).getText(
                  'omuz4ztx' /* All reviews */,
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      fontSize: 20.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w600,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
              ),
              actions: [],
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primaryBackground,
                  ),
                ),
              ),
              centerTitle: true,
            ),
            body: SafeArea(
              top: true,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(15.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Text(
                                            valueOrDefault<String>(
                                              functions.getAverageRating(widget
                                                  .salonData!.salonRatings
                                                  .toList()),
                                              '5.0',
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  fontSize: 20.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                          Text(
                                            FFLocalizations.of(context).getText(
                                              'cx79bahw' /* /5 */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.poppins(
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                  fontSize: 15.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.normal,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ],
                                      ),
                                      RatingBarIndicator(
                                        itemBuilder: (context, index) => Icon(
                                          Icons.star_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                        ),
                                        direction: Axis.horizontal,
                                        rating:
                                            functions.getAverageRatingNumber(
                                                widget.salonData!.salonRatings
                                                    .toList()),
                                        unratedColor: Color(0x4057636C),
                                        itemCount: 5,
                                        itemSize: 20.0,
                                      ),
                                      Text(
                                        'Total ${allreviewsReviewsRecordList.length.toString()}${allreviewsReviewsRecordList.length == 1 ? ' Review' : ' Reviews'}',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ].divide(SizedBox(height: 10.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Icon(
                                            FFIcons.kstar01w1,
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            size: 13.0,
                                          ),
                                          Text(
                                            FFLocalizations.of(context).getText(
                                              'yw93qo4t' /* 5 */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  fontSize: 13.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    5.0, 0.0, 0.0, 0.0),
                                            child: LinearPercentIndicator(
                                              percent:
                                                  functions.getRatingProgress(
                                                      allreviewsReviewsRecordList
                                                          .where((e) =>
                                                              e.rating == 5)
                                                          .toList()
                                                          .map((e) => e.rating)
                                                          .toList(),
                                                      allreviewsReviewsRecordList
                                                          .length),
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.35,
                                              lineHeight: 7.0,
                                              animation: true,
                                              animateFromLastPercent: true,
                                              progressColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              barRadius: Radius.circular(20.0),
                                              padding: EdgeInsets.zero,
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 5.0)),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Icon(
                                            FFIcons.kstar01w1,
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            size: 13.0,
                                          ),
                                          Text(
                                            FFLocalizations.of(context).getText(
                                              'l2tzx677' /* 4 */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  fontSize: 13.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    5.0, 0.0, 0.0, 0.0),
                                            child: LinearPercentIndicator(
                                              percent:
                                                  functions.getRatingProgress(
                                                      allreviewsReviewsRecordList
                                                          .where((e) =>
                                                              e.rating == 4)
                                                          .toList()
                                                          .map((e) => e.rating)
                                                          .toList(),
                                                      allreviewsReviewsRecordList
                                                          .length),
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.35,
                                              lineHeight: 7.0,
                                              animation: true,
                                              animateFromLastPercent: true,
                                              progressColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              barRadius: Radius.circular(20.0),
                                              padding: EdgeInsets.zero,
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 5.0)),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Icon(
                                            FFIcons.kstar01w1,
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            size: 13.0,
                                          ),
                                          Text(
                                            FFLocalizations.of(context).getText(
                                              'rpj1akkg' /* 3 */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  fontSize: 13.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    5.0, 0.0, 0.0, 0.0),
                                            child: LinearPercentIndicator(
                                              percent:
                                                  functions.getRatingProgress(
                                                      allreviewsReviewsRecordList
                                                          .where((e) =>
                                                              e.rating == 3)
                                                          .toList()
                                                          .map((e) => e.rating)
                                                          .toList(),
                                                      allreviewsReviewsRecordList
                                                          .length),
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.35,
                                              lineHeight: 7.0,
                                              animation: true,
                                              animateFromLastPercent: true,
                                              progressColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              barRadius: Radius.circular(20.0),
                                              padding: EdgeInsets.zero,
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 5.0)),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Icon(
                                            FFIcons.kstar01w1,
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            size: 13.0,
                                          ),
                                          Text(
                                            FFLocalizations.of(context).getText(
                                              '1ti2hbbp' /* 2 */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  fontSize: 13.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    5.0, 0.0, 0.0, 0.0),
                                            child: LinearPercentIndicator(
                                              percent:
                                                  functions.getRatingProgress(
                                                      allreviewsReviewsRecordList
                                                          .where((e) =>
                                                              e.rating == 2)
                                                          .toList()
                                                          .map((e) => e.rating)
                                                          .toList(),
                                                      allreviewsReviewsRecordList
                                                          .length),
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.35,
                                              lineHeight: 7.0,
                                              animation: true,
                                              animateFromLastPercent: true,
                                              progressColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              barRadius: Radius.circular(20.0),
                                              padding: EdgeInsets.zero,
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 5.0)),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Icon(
                                            FFIcons.kstar01w1,
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            size: 13.0,
                                          ),
                                          Text(
                                            FFLocalizations.of(context).getText(
                                              '9l40vioi' /* 1 */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  fontSize: 13.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    7.0, 0.0, 0.0, 0.0),
                                            child: LinearPercentIndicator(
                                              percent:
                                                  functions.getRatingProgress(
                                                      allreviewsReviewsRecordList
                                                          .where((e) =>
                                                              e.rating == 1)
                                                          .toList()
                                                          .map((e) => e.rating)
                                                          .toList(),
                                                      allreviewsReviewsRecordList
                                                          .length),
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.35,
                                              lineHeight: 7.0,
                                              animation: true,
                                              animateFromLastPercent: true,
                                              progressColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              barRadius: Radius.circular(20.0),
                                              padding: EdgeInsets.zero,
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 5.0)),
                                      ),
                                    ].divide(SizedBox(height: 15.0)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      StreamBuilder<List<ReviewsRecord>>(
                        stream: queryReviewsRecord(
                          parent: widget.salonData?.reference,
                        ),
                        builder: (context, snapshot) {
                          // Customize what your widget looks like when it's loading.
                          if (!snapshot.hasData) {
                            return ReviewCardsShimmerWidget();
                          }
                          List<ReviewsRecord> listViewReviewsRecordList =
                              snapshot.data!;

                          return ListView.separated(
                            padding: EdgeInsets.fromLTRB(
                              0,
                              30.0,
                              0,
                              30.0,
                            ),
                            primary: false,
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            itemCount: listViewReviewsRecordList.length,
                            separatorBuilder: (_, __) => SizedBox(height: 15.0),
                            itemBuilder: (context, listViewIndex) {
                              final listViewReviewsRecord =
                                  listViewReviewsRecordList[listViewIndex];
                              return wrapWithModel(
                                model: _model.reviewCardModels.getModel(
                                  listViewReviewsRecord.reference.id,
                                  listViewIndex,
                                ),
                                updateCallback: () => safeSetState(() {}),
                                child: ReviewCardWidget(
                                  key: Key(
                                    'Keysoa_${listViewReviewsRecord.reference.id}',
                                  ),
                                  reviewData: listViewReviewsRecord,
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ].addToStart(SizedBox(height: 20.0)),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
