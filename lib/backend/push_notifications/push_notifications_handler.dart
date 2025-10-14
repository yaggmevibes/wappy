import 'dart:async';

import 'serialization_util.dart';
import '/backend/backend.dart';
import '../../flutter_flow/flutter_flow_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    safeSetState(() => _loading = true);
    try {
      final initialPageName = message.data['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(message.data);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: Colors.transparent,
          child: Image.asset(
            'assets/images/Component_1.png',
            fit: BoxFit.cover,
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'HomePage': ParameterData.none(),
  'Steps': ParameterData.none(),
  'Login': ParameterData.none(),
  'Register': ParameterData.none(),
  'Profile': ParameterData.none(),
  'Favorites': ParameterData.none(),
  'Booking': ParameterData.none(),
  'ClientChat': ParameterData.none(),
  'SalonDetails': (data) async => ParameterData(
        allParams: {
          'data': await getDocumentParameter<SalonsRecord>(
              data, 'data', SalonsRecord.fromSnapshot),
        },
      ),
  'MoreImages': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'Notifications': ParameterData.none(),
  'EditProfile': ParameterData.none(),
  'NotificationSettings': ParameterData.none(),
  'Security': ParameterData.none(),
  'DeviceManagement': ParameterData.none(),
  'Scan': ParameterData.none(),
  'Languages': ParameterData.none(),
  'Appearance': ParameterData.none(),
  'HelpSupport': ParameterData.none(),
  'FAQ': ParameterData.none(),
  'ContactSupport': ParameterData.none(),
  'Privacy': ParameterData.none(),
  'TermsCondition': ParameterData.none(),
  'About': ParameterData.none(),
  'JoinAsSalon': ParameterData.none(),
  'SelectServices': (data) async => ParameterData(
        allParams: {
          'salonData': await getDocumentParameter<SalonsRecord>(
              data, 'salonData', SalonsRecord.fromSnapshot),
        },
      ),
  'BookingStage': (data) async => ParameterData(
        allParams: {
          'salonData': await getDocumentParameter<SalonsRecord>(
              data, 'salonData', SalonsRecord.fromSnapshot),
        },
      ),
  'FirstTimeOrNot': (data) async => ParameterData(
        allParams: {
          'salonData': await getDocumentParameter<SalonsRecord>(
              data, 'salonData', SalonsRecord.fromSnapshot),
        },
      ),
  'ReviewConfirm': (data) async => ParameterData(
        allParams: {
          'salonData': await getDocumentParameter<SalonsRecord>(
              data, 'salonData', SalonsRecord.fromSnapshot),
        },
      ),
  'SuccessConfirmed': ParameterData.none(),
  'ReasonToDelete': (data) async => ParameterData(
        allParams: {
          'bookRef': getParameter<DocumentReference>(data, 'bookRef'),
        },
      ),
  'BookingDetails': (data) async => ParameterData(
        allParams: {
          'bookingData': await getDocumentParameter<BookingsRecord>(
              data, 'bookingData', BookingsRecord.fromSnapshot),
        },
      ),
  'ReasonReschedule': (data) async => ParameterData(
        allParams: {
          'bookData': await getDocumentParameter<BookingsRecord>(
              data, 'bookData', BookingsRecord.fromSnapshot),
        },
      ),
  'Reschedule': (data) async => ParameterData(
        allParams: {
          'bookingData': await getDocumentParameter<BookingsRecord>(
              data, 'bookingData', BookingsRecord.fromSnapshot),
        },
      ),
  'SalonCreated': ParameterData.none(),
  'HostHomePage': ParameterData.none(),
  'HostBookings': ParameterData.none(),
  'HostChat': ParameterData.none(),
  'HostProfile': ParameterData.none(),
  'SingleMessage': (data) async => ParameterData(
        allParams: {
          'receiveChat': await getDocumentParameter<ChatsRecord>(
              data, 'receiveChat', ChatsRecord.fromSnapshot),
        },
      ),
  'SearchArchive': ParameterData.none(),
  'HostServices': ParameterData.none(),
  'HostMyTeam': ParameterData.none(),
  'Paymentmethods': ParameterData.none(),
  'AddNewCard': ParameterData.none(),
  'SelectPaymentMethods': ParameterData.none(),
  'HostBookingDetails': (data) async => ParameterData(
        allParams: {
          'bookingData': await getDocumentParameter<BookingsRecord>(
              data, 'bookingData', BookingsRecord.fromSnapshot),
        },
      ),
  'HostNotification': ParameterData.none(),
  'Allreviews': (data) async => ParameterData(
        allParams: {
          'salonData': await getDocumentParameter<SalonsRecord>(
              data, 'salonData', SalonsRecord.fromSnapshot),
        },
      ),
  'SearchSalons': ParameterData.none(),
  'Login2': ParameterData.none(),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
