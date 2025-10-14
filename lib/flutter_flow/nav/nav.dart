import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';

import '/auth/base_auth_user_provider.dart';

import '/backend/push_notifications/push_notifications_handler.dart'
    show PushNotificationsHandler;
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? HomePageWidget() : StepsWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? HomePageWidget() : StepsWidget(),
        ),
        FFRoute(
          name: HomePageWidget.routeName,
          path: HomePageWidget.routePath,
          builder: (context, params) => HomePageWidget(),
        ),
        FFRoute(
          name: StepsWidget.routeName,
          path: StepsWidget.routePath,
          builder: (context, params) => StepsWidget(),
        ),
        FFRoute(
          name: LoginWidget.routeName,
          path: LoginWidget.routePath,
          builder: (context, params) => LoginWidget(),
        ),
        FFRoute(
          name: RegisterWidget.routeName,
          path: RegisterWidget.routePath,
          builder: (context, params) => RegisterWidget(),
        ),
        FFRoute(
          name: ProfileWidget.routeName,
          path: ProfileWidget.routePath,
          builder: (context, params) => ProfileWidget(),
        ),
        FFRoute(
          name: FavoritesWidget.routeName,
          path: FavoritesWidget.routePath,
          builder: (context, params) => FavoritesWidget(),
        ),
        FFRoute(
          name: BookingWidget.routeName,
          path: BookingWidget.routePath,
          builder: (context, params) => BookingWidget(),
        ),
        FFRoute(
          name: ClientChatWidget.routeName,
          path: ClientChatWidget.routePath,
          builder: (context, params) => ClientChatWidget(),
        ),
        FFRoute(
          name: SalonDetailsWidget.routeName,
          path: SalonDetailsWidget.routePath,
          asyncParams: {
            'data': getDoc(['Salons'], SalonsRecord.fromSnapshot),
          },
          builder: (context, params) => SalonDetailsWidget(
            data: params.getParam(
              'data',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: MoreImagesWidget.routeName,
          path: MoreImagesWidget.routePath,
          builder: (context, params) => MoreImagesWidget(
            imagesGallery: params.getParam<String>(
              'imagesGallery',
              ParamType.String,
              isList: true,
            ),
          ),
        ),
        FFRoute(
          name: NotificationsWidget.routeName,
          path: NotificationsWidget.routePath,
          builder: (context, params) => NotificationsWidget(),
        ),
        FFRoute(
          name: EditProfileWidget.routeName,
          path: EditProfileWidget.routePath,
          builder: (context, params) => EditProfileWidget(),
        ),
        FFRoute(
          name: NotificationSettingsWidget.routeName,
          path: NotificationSettingsWidget.routePath,
          builder: (context, params) => NotificationSettingsWidget(),
        ),
        FFRoute(
          name: SecurityWidget.routeName,
          path: SecurityWidget.routePath,
          builder: (context, params) => SecurityWidget(),
        ),
        FFRoute(
          name: DeviceManagementWidget.routeName,
          path: DeviceManagementWidget.routePath,
          builder: (context, params) => DeviceManagementWidget(),
        ),
        FFRoute(
          name: ScanWidget.routeName,
          path: ScanWidget.routePath,
          builder: (context, params) => ScanWidget(),
        ),
        FFRoute(
          name: LanguagesWidget.routeName,
          path: LanguagesWidget.routePath,
          builder: (context, params) => LanguagesWidget(),
        ),
        FFRoute(
          name: AppearanceWidget.routeName,
          path: AppearanceWidget.routePath,
          builder: (context, params) => AppearanceWidget(),
        ),
        FFRoute(
          name: HelpSupportWidget.routeName,
          path: HelpSupportWidget.routePath,
          builder: (context, params) => HelpSupportWidget(),
        ),
        FFRoute(
          name: FaqWidget.routeName,
          path: FaqWidget.routePath,
          builder: (context, params) => FaqWidget(),
        ),
        FFRoute(
          name: ContactSupportWidget.routeName,
          path: ContactSupportWidget.routePath,
          builder: (context, params) => ContactSupportWidget(),
        ),
        FFRoute(
          name: PrivacyWidget.routeName,
          path: PrivacyWidget.routePath,
          builder: (context, params) => PrivacyWidget(),
        ),
        FFRoute(
          name: TermsConditionWidget.routeName,
          path: TermsConditionWidget.routePath,
          builder: (context, params) => TermsConditionWidget(),
        ),
        FFRoute(
          name: AboutWidget.routeName,
          path: AboutWidget.routePath,
          builder: (context, params) => AboutWidget(),
        ),
        FFRoute(
          name: JoinAsSalonWidget.routeName,
          path: JoinAsSalonWidget.routePath,
          builder: (context, params) => JoinAsSalonWidget(),
        ),
        FFRoute(
          name: SelectServicesWidget.routeName,
          path: SelectServicesWidget.routePath,
          asyncParams: {
            'salonData': getDoc(['Salons'], SalonsRecord.fromSnapshot),
          },
          builder: (context, params) => SelectServicesWidget(
            salonData: params.getParam(
              'salonData',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: BookingStageWidget.routeName,
          path: BookingStageWidget.routePath,
          asyncParams: {
            'salonData': getDoc(['Salons'], SalonsRecord.fromSnapshot),
          },
          builder: (context, params) => BookingStageWidget(
            salonData: params.getParam(
              'salonData',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: FirstTimeOrNotWidget.routeName,
          path: FirstTimeOrNotWidget.routePath,
          asyncParams: {
            'salonData': getDoc(['Salons'], SalonsRecord.fromSnapshot),
          },
          builder: (context, params) => FirstTimeOrNotWidget(
            salonData: params.getParam(
              'salonData',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: ReviewConfirmWidget.routeName,
          path: ReviewConfirmWidget.routePath,
          asyncParams: {
            'salonData': getDoc(['Salons'], SalonsRecord.fromSnapshot),
          },
          builder: (context, params) => ReviewConfirmWidget(
            salonData: params.getParam(
              'salonData',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: SuccessConfirmedWidget.routeName,
          path: SuccessConfirmedWidget.routePath,
          builder: (context, params) => SuccessConfirmedWidget(),
        ),
        FFRoute(
          name: ReasonToDeleteWidget.routeName,
          path: ReasonToDeleteWidget.routePath,
          builder: (context, params) => ReasonToDeleteWidget(
            bookRef: params.getParam(
              'bookRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Bookings'],
            ),
          ),
        ),
        FFRoute(
          name: BookingDetailsWidget.routeName,
          path: BookingDetailsWidget.routePath,
          asyncParams: {
            'bookingData': getDoc(['Bookings'], BookingsRecord.fromSnapshot),
          },
          builder: (context, params) => BookingDetailsWidget(
            bookingData: params.getParam(
              'bookingData',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: ReasonRescheduleWidget.routeName,
          path: ReasonRescheduleWidget.routePath,
          asyncParams: {
            'bookData': getDoc(['Bookings'], BookingsRecord.fromSnapshot),
          },
          builder: (context, params) => ReasonRescheduleWidget(
            bookData: params.getParam(
              'bookData',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: RescheduleWidget.routeName,
          path: RescheduleWidget.routePath,
          asyncParams: {
            'bookingData': getDoc(['Bookings'], BookingsRecord.fromSnapshot),
          },
          builder: (context, params) => RescheduleWidget(
            bookingData: params.getParam(
              'bookingData',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: SalonCreatedWidget.routeName,
          path: SalonCreatedWidget.routePath,
          builder: (context, params) => SalonCreatedWidget(),
        ),
        FFRoute(
          name: HostHomePageWidget.routeName,
          path: HostHomePageWidget.routePath,
          builder: (context, params) => HostHomePageWidget(),
        ),
        FFRoute(
          name: HostBookingsWidget.routeName,
          path: HostBookingsWidget.routePath,
          builder: (context, params) => HostBookingsWidget(),
        ),
        FFRoute(
          name: HostChatWidget.routeName,
          path: HostChatWidget.routePath,
          builder: (context, params) => HostChatWidget(),
        ),
        FFRoute(
          name: HostProfileWidget.routeName,
          path: HostProfileWidget.routePath,
          builder: (context, params) => HostProfileWidget(),
        ),
        FFRoute(
          name: SingleMessageWidget.routeName,
          path: SingleMessageWidget.routePath,
          asyncParams: {
            'receiveChat': getDoc(['Chats'], ChatsRecord.fromSnapshot),
          },
          builder: (context, params) => SingleMessageWidget(
            receiveChat: params.getParam(
              'receiveChat',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: SearchArchiveWidget.routeName,
          path: SearchArchiveWidget.routePath,
          builder: (context, params) => SearchArchiveWidget(),
        ),
        FFRoute(
          name: HostServicesWidget.routeName,
          path: HostServicesWidget.routePath,
          builder: (context, params) => HostServicesWidget(),
        ),
        FFRoute(
          name: HostMyTeamWidget.routeName,
          path: HostMyTeamWidget.routePath,
          builder: (context, params) => HostMyTeamWidget(),
        ),
        FFRoute(
          name: PaymentmethodsWidget.routeName,
          path: PaymentmethodsWidget.routePath,
          builder: (context, params) => PaymentmethodsWidget(),
        ),
        FFRoute(
          name: AddNewCardWidget.routeName,
          path: AddNewCardWidget.routePath,
          builder: (context, params) => AddNewCardWidget(),
        ),
        FFRoute(
          name: SelectPaymentMethodsWidget.routeName,
          path: SelectPaymentMethodsWidget.routePath,
          builder: (context, params) => SelectPaymentMethodsWidget(),
        ),
        FFRoute(
          name: HostBookingDetailsWidget.routeName,
          path: HostBookingDetailsWidget.routePath,
          asyncParams: {
            'bookingData': getDoc(['Bookings'], BookingsRecord.fromSnapshot),
          },
          builder: (context, params) => HostBookingDetailsWidget(
            bookingData: params.getParam(
              'bookingData',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: HostNotificationWidget.routeName,
          path: HostNotificationWidget.routePath,
          builder: (context, params) => HostNotificationWidget(),
        ),
        FFRoute(
          name: AllreviewsWidget.routeName,
          path: AllreviewsWidget.routePath,
          asyncParams: {
            'salonData': getDoc(['Salons'], SalonsRecord.fromSnapshot),
          },
          builder: (context, params) => AllreviewsWidget(
            salonData: params.getParam(
              'salonData',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: SearchSalonsWidget.routeName,
          path: SearchSalonsWidget.routePath,
          builder: (context, params) => SearchSalonsWidget(),
        ),
        FFRoute(
          name: Login2Widget.routeName,
          path: Login2Widget.routePath,
          builder: (context, params) => Login2Widget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/steps';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/Component_1.png',
                    fit: BoxFit.cover,
                  ),
                )
              : PushNotificationsHandler(child: page);

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
