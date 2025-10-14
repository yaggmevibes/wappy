import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/chats/host_chat_card/host_chat_card_widget.dart';
import '/chats/shimmer_chat_lists/shimmer_chat_lists_widget.dart';
import '/components/empty_chat_host/empty_chat_host_widget.dart';
import '/components/host_notifications/host_notifications_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/host_side/host_navbar/host_navbar_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'host_chat_model.dart';
export 'host_chat_model.dart';

class HostChatWidget extends StatefulWidget {
  const HostChatWidget({super.key});

  static String routeName = 'HostChat';
  static String routePath = '/hostChat';

  @override
  State<HostChatWidget> createState() => _HostChatWidgetState();
}

class _HostChatWidgetState extends State<HostChatWidget> {
  late HostChatModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HostChatModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(0.0),
          child: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            automaticallyImplyLeading: false,
            actions: [],
            centerTitle: false,
          ),
        ),
        body: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    40.0, 0.0, 0.0, 0.0),
                                child: Text(
                                  FFLocalizations.of(context).getText(
                                    'vvfyfyw7' /* Messages */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        fontSize: 20.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ),
                          ),
                          wrapWithModel(
                            model: _model.hostNotificationsModel,
                            updateCallback: () => safeSetState(() {}),
                            child: HostNotificationsWidget(),
                          ),
                        ],
                      ),
                    ),
                    StreamBuilder<List<ChatsRecord>>(
                      stream: queryChatsRecord(
                        queryBuilder: (chatsRecord) => chatsRecord
                            .where(
                              'userIds',
                              arrayContains: currentUserReference,
                            )
                            .orderBy('time', descending: true),
                      ),
                      builder: (context, snapshot) {
                        // Customize what your widget looks like when it's loading.
                        if (!snapshot.hasData) {
                          return ShimmerChatListsWidget();
                        }
                        List<ChatsRecord> listViewChatsRecordList =
                            snapshot.data!;
                        if (listViewChatsRecordList.isEmpty) {
                          return Container(
                            height: MediaQuery.sizeOf(context).height * 0.7,
                            child: EmptyChatHostWidget(),
                          );
                        }

                        return ListView.separated(
                          padding: EdgeInsets.fromLTRB(
                            0,
                            30.0,
                            0,
                            0,
                          ),
                          primary: false,
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          itemCount: listViewChatsRecordList.length,
                          separatorBuilder: (_, __) => SizedBox(height: 15.0),
                          itemBuilder: (context, listViewIndex) {
                            final listViewChatsRecord =
                                listViewChatsRecordList[listViewIndex];
                            return InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(
                                  SingleMessageWidget.routeName,
                                  queryParameters: {
                                    'receiveChat': serializeParam(
                                      listViewChatsRecord,
                                      ParamType.Document,
                                    ),
                                  }.withoutNulls,
                                  extra: <String, dynamic>{
                                    'receiveChat': listViewChatsRecord,
                                  },
                                );

                                await listViewChatsRecord.reference.update({
                                  ...mapToFirestore(
                                    {
                                      'lastSeenBy': FieldValue.arrayUnion(
                                          [currentUserReference]),
                                    },
                                  ),
                                });
                              },
                              child: wrapWithModel(
                                model: _model.hostChatCardModels.getModel(
                                  listViewChatsRecord.reference.id,
                                  listViewIndex,
                                ),
                                updateCallback: () => safeSetState(() {}),
                                child: HostChatCardWidget(
                                  key: Key(
                                    'Keymdl_${listViewChatsRecord.reference.id}',
                                  ),
                                  chatData: listViewChatsRecord,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            wrapWithModel(
              model: _model.hostNavbarModel,
              updateCallback: () => safeSetState(() {}),
              child: HostNavbarWidget(
                page: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
