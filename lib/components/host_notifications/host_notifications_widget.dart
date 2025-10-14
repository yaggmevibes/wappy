import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'host_notifications_model.dart';
export 'host_notifications_model.dart';

class HostNotificationsWidget extends StatefulWidget {
  const HostNotificationsWidget({super.key});

  @override
  State<HostNotificationsWidget> createState() =>
      _HostNotificationsWidgetState();
}

class _HostNotificationsWidgetState extends State<HostNotificationsWidget> {
  late HostNotificationsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HostNotificationsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FlutterFlowIconButton(
      borderRadius: 8.0,
      buttonSize: 35.0,
      fillColor: FlutterFlowTheme.of(context).secondaryBackground,
      icon: Icon(
        FFIcons.kbellPlus,
        color: FlutterFlowTheme.of(context).primaryText,
        size: 18.0,
      ),
      onPressed: () async {
        context.pushNamed(HostNotificationWidget.routeName);
      },
    );
  }
}
