import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['es', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? esText = '',
    String? enText = '',
  }) =>
      [esText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // HomePage
  {
    'qlhnwt11': {
      'es': 'Location',
      'en': '',
    },
    '6aw1pp7q': {
      'es': 'Search',
      'en': '',
    },
    '6b8g0hmq': {
      'es': 'No es solo verte bien\nSino, sentirte bien',
      'en': '',
    },
    '37wqdw6y': {
      'es': 'Book now',
      'en': '',
    },
    'rmte2jfc': {
      'es': 'Recommended',
      'en': '',
    },
    'w333euiq': {
      'es': 'See all',
      'en': '',
    },
    't7px3i5e': {
      'es': 'Categories',
      'en': '',
    },
    '88mxos6e': {
      'es': 'Near you',
      'en': '',
    },
    'y1nixbxy': {
      'es': 'See all',
      'en': '',
    },
    'dwto7qob': {
      'es': 'Home',
      'en': '',
    },
  },
  // Steps
  {
    'onw4phr1': {
      'es': 'Cuidado\nPersonalizado',
      'en': '',
    },
    '7e8lxsbm': {
      'es':
          'Descubre una rutina de belleza hecha a tu medida. En Wappy, entendemos que cada piel y cuerpo son únicos. Por eso, hemos desarrollado un sistema que conectamos a expertos de belleza, cuidado personal y cosmética a tu alcance.',
      'en': '',
    },
    'fqvees86': {
      'es': 'Reservas al\nInstante',
      'en': '',
    },
    'rk6nhnhf': {
      'es':
          'Tu tiempo es valioso, y queremos ayudarte a aprovecharlo al máximo. Con Wappy, agendar tus servicios de belleza nunca ha sido tan facil',
      'en': '',
    },
    'p7g0yuty': {
      'es': 'Recordatorios\nPersonalizados',
      'en': '',
    },
    'gu8il38t': {
      'es':
          'Mantén tu rutina de belleza siempre bajo control con nuestros recordatorios\npersonalizados. En Wappy, nos aseguramos de que nunca te pierdas una cita ni olvides tus tratamientos.',
      'en': '',
    },
    'dws4vvrk': {
      'es': 'Reseñas y\nRecomendaciones',
      'en': '',
    },
    'd06fjxz3': {
      'es':
          'Confía en la experiencia colectiva de nuestra comunidad para encontrar los productos y servicios de belleza que mejor se adaptan a ti.',
      'en': '',
    },
    'kr5t2o4g': {
      'es': 'Omitir',
      'en': 'Skip',
    },
    'd6cfqip7': {
      'es': 'Home',
      'en': '',
    },
  },
  // Login
  {
    '9nlvxo79': {
      'es': '🌟 ¡Bienvenido de nuevo! 🌟',
      'en': '🌟Welcome Back! 🌟',
    },
    'ji2yg7jm': {
      'es': 'Inicia sesión para continuar',
      'en': 'Login to continue',
    },
    'qyywj3cc': {
      'es': 'Email',
      'en': '',
    },
    'doksad88': {
      'es': 'Correo electronico',
      'en': '',
    },
    'fi3f9wfc': {
      'es': 'Contraseña',
      'en': 'Password',
    },
    'af7i5das': {
      'es': 'Iniciar sesión',
      'en': 'Login',
    },
    'yy2q6b79': {
      'es': 'Iniciar sesión como Partner',
      'en': 'Login as  Partner',
    },
    'ftggg6fh': {
      'es': '¿No tienes una cuenta?',
      'en': 'Don\'t have an account?',
    },
    'nceyxeye': {
      'es': 'Registrarse',
      'en': 'Sign up',
    },
    'hsen2m1u': {
      'es': 'o',
      'en': 'or',
    },
    'qytk07wo': {
      'es': 'Iniciar sesión con Apple',
      'en': 'Sign in with Apple',
    },
    'vkk4wt23': {
      'es': 'Continue with Google',
      'en': '',
    },
    'rps91pib': {
      'es': 'Continue with Facebook',
      'en': '',
    },
    '52o7ue1u': {
      'es': 'Home',
      'en': '',
    },
  },
  // Register
  {
    'sfh5tzqa': {
      'es': 'Create New Account 🔒',
      'en': '',
    },
    'f1y5r335': {
      'es': 'Create your account in seconds. Your privacy is important to us.',
      'en': '',
    },
    'gr0jhitt': {
      'es': 'Full name',
      'en': '',
    },
    'tfjslzf1': {
      'es': 'Enter your name',
      'en': '',
    },
    '6m2p0zm9': {
      'es': 'Email',
      'en': '',
    },
    '89mxqhvf': {
      'es': 'TextField',
      'en': '',
    },
    '0wwi6yk4': {
      'es': 'client@gmail.com',
      'en': '',
    },
    'pyppv79v': {
      'es': 'Password',
      'en': '',
    },
    'esyca8pe': {
      'es': '11111111',
      'en': '',
    },
    'mz84u900': {
      'es': 'Sign up',
      'en': '',
    },
    '2bo6vm93': {
      'es': 'Already have an account?',
      'en': '',
    },
    'abb5lshi': {
      'es': 'Sign in',
      'en': '',
    },
    'rghk624u': {
      'es': 'or',
      'en': 'or',
    },
    'qfaqh19j': {
      'es': 'Sign in with Apple',
      'en': 'Sign in with Apple',
    },
    'dtdz8q7l': {
      'es': 'Continue with Google',
      'en': 'Continue with Google',
    },
    '4f4i4t1l': {
      'es': 'Continue with Facebook',
      'en': '',
    },
    'q8emhqce': {
      'es': 'Home',
      'en': '',
    },
  },
  // Profile
  {
    'z6qjz2fp': {
      'es': 'Profile',
      'en': '',
    },
    'vvfcqsu8': {
      'es': 'Join as a service provider',
      'en': '',
    },
    '33sj72z9': {
      'es': 'Upcoming Bookings',
      'en': '',
    },
    '61dlbvs7': {
      'es': 'See all',
      'en': '',
    },
    'ks0jsp2k': {
      'es': 'General settings',
      'en': '',
    },
    'rpyz6r1x': {
      'es': 'Account settings',
      'en': '',
    },
    'x0mjf6fh': {
      'es': 'Notifications',
      'en': '',
    },
    'zqvj0xox': {
      'es': 'Payment methods',
      'en': '',
    },
    'vjlb1b8s': {
      'es': 'Security',
      'en': '',
    },
    'jo4hwhmd': {
      'es': 'Language',
      'en': '',
    },
    'nbepm2gk': {
      'es': 'Appearance',
      'en': '',
    },
    '61btz48a': {
      'es': 'Help center',
      'en': '',
    },
    '1f82ngof': {
      'es': 'About App',
      'en': '',
    },
    'lhz96kbs': {
      'es': 'Logout',
      'en': '',
    },
    'q1n9kww2': {
      'es': 'Home',
      'en': '',
    },
  },
  // Favorites
  {
    'k8p2e0f6': {
      'es': 'Favorites',
      'en': '',
    },
    'bb0uyg3x': {
      'es': 'Home',
      'en': '',
    },
  },
  // Booking
  {
    'fa37ylqp': {
      'es': 'My bookings',
      'en': '',
    },
    'gseipyua': {
      'es': 'Upcoming',
      'en': '',
    },
    'cjc0bgrq': {
      'es': 'Completed',
      'en': '',
    },
    'dd5pixb0': {
      'es': 'Cancelled',
      'en': '',
    },
    'cyu4aqnd': {
      'es': 'Home',
      'en': '',
    },
  },
  // ClientChat
  {
    'gpya6md6': {
      'es': 'Messages',
      'en': '',
    },
    'mlo84q6c': {
      'es': 'Home',
      'en': '',
    },
  },
  // SalonDetails
  {
    'r3omkuhk': {
      'es': 'No ratings yet',
      'en': '',
    },
    '9elo1nif': {
      'es': 'Share',
      'en': '',
    },
    'glt31daw': {
      'es': 'Website',
      'en': '',
    },
    'g1agz8m3': {
      'es': 'Directions',
      'en': '',
    },
    'y4x2y06r': {
      'es': 'Services',
      'en': '',
    },
    'wih6p082': {
      'es': 'See all',
      'en': '',
    },
    'ps2jsnjz': {
      'es': 'Team',
      'en': '',
    },
    '789r3f8r': {
      'es': 'See all',
      'en': '',
    },
    'mlgk5k8u': {
      'es': 'Reviews',
      'en': '',
    },
    'jm47k923': {
      'es': 'See all',
      'en': '',
    },
    '9ecym2x4': {
      'es': 'About',
      'en': '',
    },
    'm4hszrwt': {
      'es': 'Opening times',
      'en': '',
    },
    'rcygo381': {
      'es': 'Closed',
      'en': '',
    },
    'hldqtrwi': {
      'es': 'You Might Also Like',
      'en': '',
    },
    'y3ub30vb': {
      'es': 'Book now',
      'en': '',
    },
    '8y9bu3hn': {
      'es': 'Home',
      'en': '',
    },
  },
  // MoreImages
  {
    '88x3bsrt': {
      'es': 'Home',
      'en': '',
    },
  },
  // Notifications
  {
    'vll2g46y': {
      'es': 'Notifications',
      'en': '',
    },
    '02ftf52q': {
      'es': 'Upcoming Appointment',
      'en': '',
    },
    'amlk289g': {
      'es': '1 June  |  09:00 AM',
      'en': '',
    },
    'n6fpkomd': {
      'es':
          'You have an appointment at Salon Brooklyn  today at 3:00 PM. Be ready to glow!',
      'en': '',
    },
    'yx0npd84': {
      'es': 'Flash Deal Just for You',
      'en': '',
    },
    'xpfr5j1y': {
      'es': 'Today  |  11:25 AM',
      'en': '',
    },
    'd3ey9ega': {
      'es':
          'Only today: 20% off on manicures at Nail Bliss. Limited slots, book now!',
      'en': '',
    },
    'zw7dqphi': {
      'es': 'New Message from Salon',
      'en': '',
    },
    'yvo87wez': {
      'es': '28 March  |  15:48 PM',
      'en': '',
    },
    'vd36182i': {
      'es':
          'Beauty salon replied to your question. Open chat to check their message.',
      'en': '',
    },
    '6ljn7q3n': {
      'es': 'Booking Confirmed!',
      'en': '',
    },
    '7xhj15xg': {
      'es': '2 March  |  14:41 PM',
      'en': '',
    },
    '05yd04en': {
      'es':
          'You’re all set! Your appointment with Anna at Luxe Studio is confirmed!',
      'en': '',
    },
    'sxtuh4xg': {
      'es': 'Home',
      'en': '',
    },
  },
  // EditProfile
  {
    'vop2ndcw': {
      'es': 'Edit Profile',
      'en': '',
    },
    '93jlza8j': {
      'es': 'Main information',
      'en': '',
    },
    '6uwqjxgg': {
      'es': 'Full Name',
      'en': '',
    },
    'zst9s9wi': {
      'es': 'Enter your full name',
      'en': '',
    },
    '0siam0hn': {
      'es': 'Email',
      'en': '',
    },
    '492h0se5': {
      'es': 'Emter your email',
      'en': '',
    },
    'tc8vc0sf': {
      'es': 'Gender',
      'en': '',
    },
    '41o0o7pm': {
      'es': 'Age',
      'en': '',
    },
    'qazsi2q5': {
      'es': 'Enter your age',
      'en': '',
    },
    '2nj88z7y': {
      'es': 'Save changes',
      'en': '',
    },
    'el845uvn': {
      'es': 'Home',
      'en': '',
    },
  },
  // NotificationSettings
  {
    '7ivdzg4w': {
      'es': 'Notifications',
      'en': '',
    },
    'hq96l4gr': {
      'es': 'Appointment Notifications',
      'en': '',
    },
    '2j4594ls': {
      'es': 'Receive a notification when your booking is confirmed.',
      'en': '',
    },
    'oybunb4q': {
      'es': 'Chat Notifications',
      'en': '',
    },
    '865wcwvf': {
      'es': 'Receive a notification when you get a new message.',
      'en': '',
    },
    'kjcq2yvz': {
      'es': 'Salon Activity',
      'en': '',
    },
    '6qf8c1n0': {
      'es': 'Know when your favorite salon adds new services.',
      'en': '',
    },
    'gf7u2ifq': {
      'es': 'Offers & Promotions',
      'en': '',
    },
    '2ybqt5p8': {
      'es': 'Be the first to know about special discounts.',
      'en': '',
    },
    'ux6lv288': {
      'es': 'Home',
      'en': '',
    },
  },
  // Security
  {
    'lrc8u4oe': {
      'es': 'Security',
      'en': '',
    },
    'ifeksmup': {
      'es': 'Biometric ID',
      'en': '',
    },
    '3c8jqk3k': {
      'es': 'Face ID ',
      'en': '',
    },
    '9n7ljhk6': {
      'es': 'Google authenticator (2FA)',
      'en': '',
    },
    'i16kh5qf': {
      'es': 'Password',
      'en': '',
    },
    'piczbmex': {
      'es': 'Set a unique password.',
      'en': '',
    },
    '8oma9sbz': {
      'es': 'Set password',
      'en': '',
    },
    'na5zz7va': {
      'es': 'Device Management',
      'en': '',
    },
    'i09p2mv5': {
      'es': 'Manage your account on the various devices.',
      'en': '',
    },
    'ub2iwk7c': {
      'es': 'Delete account',
      'en': '',
    },
    'fx5qph2r': {
      'es': 'Erase your account and data for good. Please proceed carefully.',
      'en': '',
    },
    'ykyvwtmy': {
      'es': 'Home',
      'en': '',
    },
  },
  // DeviceManagement
  {
    'gto83pe6': {
      'es': 'Security',
      'en': '',
    },
    'od9btat1': {
      'es': 'Link SheBeauty Desktop by scanning a QR Code',
      'en': '',
    },
    'dhu6rylz': {
      'es': 'Link Desktop Device',
      'en': '',
    },
    'vsbocd91': {
      'es': 'This Device',
      'en': '',
    },
    'b7oqn2gd': {
      'es': 'Iphone 16',
      'en': '',
    },
    '1j58q6qk': {
      'es': 'SheBeauty IOS 18',
      'en': '',
    },
    '9lrsi8qj': {
      'es': 'New York, USA * online',
      'en': '',
    },
    '3y51r1n3': {
      'es': 'Terminate all other sessions',
      'en': '',
    },
    'qvtahuyy': {
      'es': 'Home',
      'en': '',
    },
  },
  // Scan
  {
    '0y91b1vq': {
      'es': 'Security',
      'en': '',
    },
    'l5rsdwt5': {
      'es': 'Scan QR Code',
      'en': '',
    },
    '0hc9rl4c': {
      'es': 'Scan the QR code below to get connected',
      'en': '',
    },
    'qx1t4rpd': {
      'es': 'Home',
      'en': '',
    },
  },
  // Languages
  {
    '4bbc5zlx': {
      'es': 'Select language',
      'en': '',
    },
    'kiftf021': {
      'es': 'Save',
      'en': '',
    },
    'wf1bu3ci': {
      'es': 'Home',
      'en': '',
    },
  },
  // Appearance
  {
    'heinitoh': {
      'es': 'Appearance',
      'en': '',
    },
    '6417s3aw': {
      'es': 'Light mode',
      'en': '',
    },
    'a92rxzoz': {
      'es': 'Dark mode',
      'en': '',
    },
    'ga5sgjgx': {
      'es': 'System mode',
      'en': '',
    },
    'dodowy8q': {
      'es': 'Choose your preferred appearance mode for the app.',
      'en': '',
    },
    'jtk2dhjl': {
      'es': 'Home',
      'en': '',
    },
  },
  // HelpSupport
  {
    '232mmehc': {
      'es': 'Help & Support',
      'en': '',
    },
    'ckbxz7sj': {
      'es': 'FAQ',
      'en': '',
    },
    '8yuljrdn': {
      'es': 'Contact support',
      'en': '',
    },
    'mg47k282': {
      'es': 'Privacy Policy',
      'en': '',
    },
    '4f1caw4o': {
      'es': 'Terms & Conditions',
      'en': '',
    },
    '9o9elxe3': {
      'es': 'Partner',
      'en': '',
    },
    'p4lg6aa8': {
      'es': 'Feedback',
      'en': '',
    },
    'q55cnxz5': {
      'es': 'Rate us',
      'en': '',
    },
    'r65ple8c': {
      'es': 'Home',
      'en': '',
    },
  },
  // FAQ
  {
    'i62b93x5': {
      'es': 'Help & Support',
      'en': '',
    },
    'hyzvdr6o': {
      'es': 'Home',
      'en': '',
    },
  },
  // ContactSupport
  {
    'p31p7mcd': {
      'es': 'Contact support',
      'en': '',
    },
    'n2fr978u': {
      'es': 'Website',
      'en': '',
    },
    'dat00hoh': {
      'es': 'Customer support',
      'en': '',
    },
    'yasvl3sv': {
      'es': 'Facebook',
      'en': '',
    },
    'p66jmew7': {
      'es': 'Whatsapp',
      'en': '',
    },
    'ckn4crn5': {
      'es': 'Telegram',
      'en': '',
    },
    '0veazhis': {
      'es': 'Instagram',
      'en': '',
    },
    'vxn20kot': {
      'es': 'Home',
      'en': '',
    },
  },
  // Privacy
  {
    'c689xfoa': {
      'es': 'Privacy Policy',
      'en': '',
    },
    'bl2raob5': {
      'es': 'Privacy Policy for SheBeauty\nEffective Date:  06.08.2025',
      'en': '',
    },
    '57go5f6f': {
      'es': '\n\n1. Introduction',
      'en': '',
    },
    '71y33ckt': {
      'es':
          '\n\nWelcome to SheBeauty. Your privacy is important to us, and we are committed to protecting your personal data. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our mobile app.',
      'en': '',
    },
    'qkdsd1wf': {
      'es': '\n\n2. Information We Collect',
      'en': '',
    },
    'zsk5pobv': {
      'es':
          '\n\nWe may collect the following types of information:\n\nPersonal Information: Name, phone number, email address, profile photo, location.\n\nBooking Information: Services booked, appointment times, payment status.\n\nDevice Information: Device type, operating system, IP address, app usage data.\n\nMessages: Conversations between users and salons for appointment details.',
      'en': '',
    },
    '2epvokag': {
      'es': '\n\n3. How We Use Your Information',
      'en': '',
    },
    'xfimrihi': {
      'es':
          '\n\nWe use your information to:\n\nProvide and manage appointments and bookings.\n\nConnect you with beauty salons and professionals.\n\nSend notifications (e.g., appointment reminders, offers).\n\nImprove app functionality and user experience.\n\nEnsure account security and prevent fraud.\n\n',
      'en': '',
    },
    'qhk8wz9p': {
      'es': '\n\n4. Your Choices',
      'en': '',
    },
    'ioz4frwr': {
      'es':
          '\n\nYou can access or update your personal information in your profile.\n\nYou may opt out of push notifications in your phone settings.\n\nYou can delete your account at any time by contacting support.',
      'en': '',
    },
    'w584rdzz': {
      'es': '\n\n5. Data Security',
      'en': '',
    },
    'xu6iflv9': {
      'es':
          '\n\nWe implement industry-standard security measures to protect your information. However, no system is 100% secure.',
      'en': '',
    },
    'v4cmwxo1': {
      'es': '\n\n6. Contact Us',
      'en': '',
    },
    'd1frxazj': {
      'es':
          '\n\nIf you have questions or concerns, contact us at:\n📧 support@shebeauty.app',
      'en': '',
    },
    'op2fknd8': {
      'es': 'Home',
      'en': '',
    },
  },
  // TermsCondition
  {
    'ef03nixc': {
      'es': 'Terms & Conditions',
      'en': '',
    },
    '4texefar': {
      'es': 'Terms and Conditions for SheBeauty\nEffective Date: 06.08.2025',
      'en': '',
    },
    'tt1vr1z3': {
      'es': '\n\n1. Introduction',
      'en': '',
    },
    'bmivz0hd': {
      'es':
          '\n\nWelcome to SheBeauty, the mobile application (“App”) operated by [Your Company Name] (“we”, “us”, “our”). These Terms and Conditions govern your use of SheBeauty as a Client (user booking services) or Worker (salon or independent beauty professional).\n\nBy downloading, accessing, or using the app, you agree to these Terms. If you do not agree, do not use the app.',
      'en': '',
    },
    '97ifp1xm': {
      'es': '\n\n2. Account Registration',
      'en': '',
    },
    'ygo32aog': {
      'es':
          '\n\nYou must be at least 18 years old to use SheBeauty.\n\nYou agree to provide accurate, current, and complete information during sign-up.\n\nYou are responsible for maintaining the confidentiality of your account and password.',
      'en': '',
    },
    '6kqtvijo': {
      'es': '\n\n3. User Roles',
      'en': '',
    },
    'm474oetz': {
      'es':
          '\n\nClient: You can browse salons, book services, chat with salons, and leave reviews.\n\nWorker (Seller): You may offer beauty services, manage appointments, and communicate with clients.',
      'en': '',
    },
    '0k74bhtl': {
      'es': '\n\n4. Bookings & Payments',
      'en': '',
    },
    'wj8fzf2j': {
      'es':
          '\n\nAll bookings made through SheBeauty are subject to availability.\n\nSome salons may require upfront or full payment.\n\nCancellation and refund policies are determined by the salon or worker and must be clearly communicated.',
      'en': '',
    },
    'ojetsim8': {
      'es': '\n\n5. Conduct Guidelines',
      'en': '',
    },
    'wyplkxag': {
      'es':
          '\n\nYou agree not to:\n\nUse false information or impersonate another person.\n\nPost harmful, offensive, or abusive content.\n\nViolate any laws or third-party rights.\n\nWe reserve the right to suspend or terminate accounts for violating these rules.',
      'en': '',
    },
    'rb12ziw7': {
      'es': '\n\n6. Reviews and Ratings',
      'en': '',
    },
    'cxizw6qi': {
      'es':
          '\n\nClients may leave reviews and ratings after appointments. Reviews must be honest and respectful. We may remove reviews that violate our policies.',
      'en': '',
    },
    'k4u123fw': {
      'es': '\n\nContact Us',
      'en': '',
    },
    '66k096of': {
      'es': '\n\nFor questions or support:\n📧 support@shebeauty.app',
      'en': '',
    },
    'nih1yfry': {
      'es': 'Home',
      'en': '',
    },
  },
  // About
  {
    'd7nu19l8': {
      'es': 'About',
      'en': '',
    },
    'lgjf7nx0': {
      'es': 'Stylee',
      'en': '',
    },
    'xhyf082x': {
      'es': '1.0.0',
      'en': '',
    },
    'cg9eu0ce': {
      'es':
          'Stylee is your personal gateway to expert beauty care — built exclusively for women. Whether you’re looking to book a haircut, manicure, facial, or any beauty treatment, SheBeauty connects you instantly with trusted salons and independent beauty professionals near you.',
      'en': '',
    },
    '4abo2vcc': {
      'es': 'Home',
      'en': '',
    },
  },
  // JoinAsSalon
  {
    'pm8mvbng': {
      'es': 'Salon details',
      'en': '',
    },
    '1voilfj9': {
      'es': 'Tell us about your salon',
      'en': '',
    },
    '1ha7uzt9': {
      'es':
          'Start by providing your salon’s name and the type of beauty services you offer.',
      'en': '',
    },
    'p1caswab': {
      'es': 'Salon name',
      'en': '',
    },
    'h66q43tm': {
      'es': 'Enter salon\'s name',
      'en': '',
    },
    'b9fuooun': {
      'es': 'Salon Type',
      'en': '',
    },
    'g3ontmlm': {
      'es': 'About salon',
      'en': '',
    },
    'x2bi4u9a': {
      'es': 'Short description',
      'en': '',
    },
    'w9obd57m': {
      'es': 'Add location & showcase your space',
      'en': '',
    },
    '9amzl0q6': {
      'es':
          'Help clients find you and see your beautiful space with a few photos.',
      'en': '',
    },
    'j725j58t': {
      'es': 'City & Street Address',
      'en': '',
    },
    'bmunltte': {
      'es': 'New york street 22...',
      'en': '',
    },
    'eeercj3c': {
      'es': 'Add photos',
      'en': '',
    },
    'v4p29nwj': {
      'es': 'Set your availability',
      'en': '',
    },
    'hlp56h9k': {
      'es': ' Let clients know when you’re open by setting weekly hours.',
      'en': '',
    },
    'h23vaocc': {
      'es': 'Closed',
      'en': '',
    },
    'f9ebgvtc': {
      'es': 'From',
      'en': '',
    },
    'b04z4z9o': {
      'es': 'To',
      'en': '',
    },
    'pe9m1s7p': {
      'es': 'What do you offer?',
      'en': '',
    },
    'jjgpuztz': {
      'es':
          'List all the services your salon offers — from haircuts to facials. Include pricing and duration to make it easier for clients to book.',
      'en': '',
    },
    'hclx78r2': {
      'es': 'Add your services',
      'en': '',
    },
    '28awervp': {
      'es': 'Add new',
      'en': '',
    },
    'e0k32dqi': {
      'es': 'Add Your Team',
      'en': '',
    },
    'adegm6af': {
      'es':
          'Showcase the professionals who deliver your services. Clients trust salons with clear, professional teams.',
      'en': '',
    },
    'xehf0vye': {
      'es': 'Name',
      'en': '',
    },
    'h8mz2cwv': {
      'es': 'Name',
      'en': '',
    },
    'kh87lpq7': {
      'es': 'Save',
      'en': '',
    },
    '7v8io4w4': {
      'es': 'Add more members',
      'en': '',
    },
    'wga8qdqm': {
      'es': 'Next',
      'en': '',
    },
    'f1xkzjns': {
      'es': 'Back',
      'en': '',
    },
    'tpaqdf5v': {
      'es': 'Home',
      'en': '',
    },
  },
  // SelectServices
  {
    'dfva3a8e': {
      'es': 'Select services',
      'en': '',
    },
    '77lkqnj9': {
      'es': 'Continue',
      'en': '',
    },
    'lhnr7f7y': {
      'es': 'Home',
      'en': '',
    },
  },
  // BookingStage
  {
    'ayifhpub': {
      'es': 'Select Experts',
      'en': '',
    },
    'phntovnu': {
      'es': 'Anyone',
      'en': '',
    },
    'sljwgsxx': {
      'es': 'Expert',
      'en': '',
    },
    '0w82hruh': {
      'es': 'Home',
      'en': '',
    },
  },
  // FirstTimeOrNot
  {
    'vjzo1jvm': {
      'es': 'Yes',
      'en': '',
    },
    'qcidcg5r': {
      'es': 'This is my first visit',
      'en': '',
    },
    'dw3lparw': {
      'es': 'No',
      'en': '',
    },
    'q6owizew': {
      'es': 'I have visited before ',
      'en': '',
    },
    'mpzzeh6h': {
      'es': 'Home',
      'en': '',
    },
  },
  // ReviewConfirm
  {
    '9h3x8i7h': {
      'es': 'Review and confirm',
      'en': '',
    },
    'yidgwpp3': {
      'es': 'No ratings yet',
      'en': '',
    },
    'bqyn8bnd': {
      'es': 'Selected services',
      'en': '',
    },
    'eclfmofn': {
      'es': 'Bill details',
      'en': '',
    },
    'k6k3k89a': {
      'es': 'Tax',
      'en': '',
    },
    '2atd168n': {
      'es': '\$5',
      'en': '',
    },
    'fs0aefrp': {
      'es': 'Promo Applied',
      'en': '',
    },
    's29wsdyw': {
      'es': '\$0',
      'en': '',
    },
    '5158xu5b': {
      'es': 'Booking fee',
      'en': '',
    },
    'lb0fmb8b': {
      'es': '\$0',
      'en': '',
    },
    '5zxjhpwf': {
      'es': 'Total',
      'en': '',
    },
    'uswtk9un': {
      'es': 'Payment method',
      'en': '',
    },
    'aexnhqgm': {
      'es': 'Change',
      'en': '',
    },
    'adyb9op3': {
      'es': 'Note',
      'en': '',
    },
    'wvduwuh1': {
      'es': 'Include comments or requests about your booking',
      'en': '',
    },
    '7ebk7gzw': {
      'es': 'Confirm',
      'en': '',
    },
    'rmmay5it': {
      'es': 'Home',
      'en': '',
    },
  },
  // SuccessConfirmed
  {
    '9kkcl6bu': {
      'es': 'Booking Confirmed',
      'en': '',
    },
    '7kzist8g': {
      'es': 'Your appointment has been successfully booked. See you soon!',
      'en': '',
    },
    'tkj38p5f': {
      'es': 'See all details',
      'en': '',
    },
    '4ge5ugra': {
      'es': 'Back to home',
      'en': '',
    },
    'z4b42vml': {
      'es': 'Home',
      'en': '',
    },
  },
  // ReasonToDelete
  {
    '16xt97tc': {
      'es': 'Cancel booking',
      'en': '',
    },
    '6bcftoyg': {
      'es': 'Reason for cancellation of the booking',
      'en': '',
    },
    'nb964y0v': {
      'es':
          'I confirm that i have reviewed and agree to the cancel schedule. I understand that changes to the booking may affect availability and fees, and i accept any associated terms and conditions.',
      'en': '',
    },
    'w7o3eng3': {
      'es': 'Submit',
      'en': '',
    },
    'e0je0j73': {
      'es': 'Home',
      'en': '',
    },
  },
  // BookingDetails
  {
    'ror43opw': {
      'es': 'Booking details',
      'en': '',
    },
    '1u0x4nxl': {
      'es': 'Selected Services',
      'en': '',
    },
    'xcii38qi': {
      'es': 'Total',
      'en': '',
    },
    '4yxq31k9': {
      'es': 'Leave a review',
      'en': '',
    },
    '94en2v4x': {
      'es': 'You left a review',
      'en': '',
    },
    '29pz2b5s': {
      'es': 'Go to messages',
      'en': '',
    },
    'u9ltmaws': {
      'es': 'Start chatting',
      'en': '',
    },
    'k6coxavj': {
      'es': 'Home',
      'en': '',
    },
  },
  // ReasonReschedule
  {
    'tf6vtk2k': {
      'es': 'Reschedule booking',
      'en': '',
    },
    'an62r98z': {
      'es': 'Reason for Reschedule ',
      'en': '',
    },
    'skeqa560': {
      'es':
          'I confirm that i have reviewed and agree to the cancel schedule. I understand that changes to the booking may affect availability and fees, and i accept any associated terms and conditions.',
      'en': '',
    },
    '3aty6yk4': {
      'es': 'Submit',
      'en': '',
    },
    'td8zvapa': {
      'es': 'Home',
      'en': '',
    },
  },
  // Reschedule
  {
    'yf7sctw0': {
      'es': 'Reschedule booking',
      'en': '',
    },
    'k2ai2msr': {
      'es': 'Submit',
      'en': '',
    },
    'ly3d3ht6': {
      'es': 'Home',
      'en': '',
    },
  },
  // SalonCreated
  {
    'd7a8u1tr': {
      'es': 'Your salon is now live!',
      'en': '',
    },
    'mohlfueo': {
      'es': 'Clients can now discover your services and book appointments.',
      'en': '',
    },
    'gzqo7uqv': {
      'es': 'View my salon',
      'en': '',
    },
    'qow26uy3': {
      'es': 'Go to dashboard',
      'en': '',
    },
    '6f6rv2a0': {
      'es': 'Home',
      'en': '',
    },
  },
  // HostHomePage
  {
    'vqs249tq': {
      'es': 'Page Title',
      'en': '',
    },
    '54qz6oqj': {
      'es': 'Welcome',
      'en': '',
    },
    'npg3rk67': {
      'es': 'Bookings',
      'en': '',
    },
    't0dd3vpu': {
      'es': 'New clients',
      'en': '',
    },
    'uqgfbpvk': {
      'es': 'Income',
      'en': '',
    },
    'nopyr86h': {
      'es': 'Recent bookings',
      'en': '',
    },
    's0zrsvek': {
      'es': 'See all',
      'en': '',
    },
    'tx0ri9zb': {
      'es': 'Earnings summary',
      'en': '',
    },
    'g5uav27j': {
      'es': '\$758',
      'en': '',
    },
    'isy58enj': {
      'es': '+21%',
      'en': '',
    },
    '0cr6tvpn': {
      'es': 'This week',
      'en': '',
    },
    'tz3jmafp': {
      'es': '\$0',
      'en': '',
    },
    'r7izsggq': {
      'es': 'No earnings yet',
      'en': '',
    },
    'lh5xxj4s': {
      'es': 'Reviews',
      'en': '',
    },
    '2fu428pv': {
      'es': 'See all',
      'en': '',
    },
    'efmdgx3m': {
      'es': 'Home',
      'en': '',
    },
  },
  // HostBookings
  {
    '44dqjitc': {
      'es': 'Bookings',
      'en': '',
    },
    'lr095hxa': {
      'es': 'Upcoming',
      'en': '',
    },
    'lumb0pqp': {
      'es': 'Completed',
      'en': '',
    },
    'kr9p3eh3': {
      'es': 'Cancelled',
      'en': '',
    },
    'a8bc9uzw': {
      'es': 'Home',
      'en': '',
    },
  },
  // HostChat
  {
    'vvfyfyw7': {
      'es': 'Messages',
      'en': '',
    },
    'nje6bxjc': {
      'es': 'Home',
      'en': '',
    },
  },
  // HostProfile
  {
    'd8rpmkdr': {
      'es': 'No ratings yet',
      'en': '',
    },
    'xbsopqyq': {
      'es': 'Bookings',
      'en': '',
    },
    '0tjwkofa': {
      'es': 'Clients',
      'en': '',
    },
    'li01jcqd': {
      'es': 'Earnings',
      'en': '',
    },
    'f8m9rw7p': {
      'es': 'My team',
      'en': '',
    },
    'cnkdymaq': {
      'es': 'My services',
      'en': '',
    },
    '5shmked1': {
      'es': 'Account settings',
      'en': '',
    },
    'fhm0erzi': {
      'es': 'Security',
      'en': '',
    },
    '5frhnqjs': {
      'es': 'Language',
      'en': '',
    },
    'nmqks94i': {
      'es': 'Appearance',
      'en': '',
    },
    'e47qn9y1': {
      'es': 'Help center',
      'en': '',
    },
    'u13eju3o': {
      'es': 'About App',
      'en': '',
    },
    '4bk4m6gh': {
      'es': 'Logout',
      'en': '',
    },
    'qj95jxbf': {
      'es': 'Home',
      'en': '',
    },
  },
  // SingleMessage
  {
    'kt5kzpe7': {
      'es': 'Page Title',
      'en': '',
    },
    'z4aiyiy4': {
      'es': 'Online',
      'en': '',
    },
    'vf75qqts': {
      'es': 'Message ...',
      'en': '',
    },
    'q4qwu3ze': {
      'es': 'Home',
      'en': '',
    },
  },
  // SearchArchive
  {
    '9405w5mp': {
      'es': 'New york, street 21...',
      'en': '',
    },
    '4ord5y32': {
      'es': 'Price',
      'en': '',
    },
    '8es407pw': {
      'es': 'Type',
      'en': '',
    },
    '1btxe87r': {
      'es': 'Rating',
      'en': '',
    },
    'r0zijxzf': {
      'es': 'Location',
      'en': '',
    },
    '5snqrmym': {
      'es': 'Sort by',
      'en': '',
    },
    'ihlznrro': {
      'es': 'Home',
      'en': '',
    },
  },
  // HostServices
  {
    '5wnpia3p': {
      'es': 'My services',
      'en': '',
    },
    'ug0jmke4': {
      'es': 'Add new',
      'en': '',
    },
    '7qf29azv': {
      'es': 'Home',
      'en': '',
    },
  },
  // HostMyTeam
  {
    'exrdpz5f': {
      'es': 'My Team',
      'en': '',
    },
    'h26jp475': {
      'es': 'Add new',
      'en': '',
    },
    '32caqkvl': {
      'es': 'Home',
      'en': '',
    },
  },
  // Paymentmethods
  {
    'b9yb2coi': {
      'es': 'Payment',
      'en': '',
    },
    'zhle0vjq': {
      'es': 'Connected',
      'en': '',
    },
    'eu0vy6y2': {
      'es': 'Add new card',
      'en': '',
    },
    '7j1ah7zo': {
      'es': 'Home',
      'en': '',
    },
  },
  // AddNewCard
  {
    'mfn5xqdf': {
      'es': 'Add new card',
      'en': '',
    },
    'n0vselou': {
      'es': 'Add',
      'en': '',
    },
    'elhjdg3r': {
      'es': 'Home',
      'en': '',
    },
  },
  // SelectPaymentMethods
  {
    'v8khlaqp': {
      'es': 'Payment',
      'en': '',
    },
    '5uniujv0': {
      'es': 'Save',
      'en': '',
    },
    'w0pc0i4g': {
      'es': 'Home',
      'en': '',
    },
  },
  // HostBookingDetails
  {
    '00wpixab': {
      'es': 'Booking details',
      'en': '',
    },
    '2ccfhv3b': {
      'es': 'Requested',
      'en': '',
    },
    'd2krmsjj': {
      'es': 'Note',
      'en': '',
    },
    'q4du6uq9': {
      'es': 'Services booked',
      'en': '',
    },
    'h4uii0mj': {
      'es': 'Payment summary',
      'en': '',
    },
    'c3xtfooj': {
      'es': 'Tax',
      'en': '',
    },
    '209ts8my': {
      'es': '\$5',
      'en': '',
    },
    's9wttqkq': {
      'es': 'Promo Applied',
      'en': '',
    },
    'fqu6skt9': {
      'es': '\$0',
      'en': '',
    },
    'kzwgngsj': {
      'es': 'Booking fee',
      'en': '',
    },
    'pf05syfq': {
      'es': '\$0',
      'en': '',
    },
    'upz7w8se': {
      'es': 'Total',
      'en': '',
    },
    'whwz3t4u': {
      'es': 'Payment method',
      'en': '',
    },
    '9ojsvudp': {
      'es': 'Verified',
      'en': '',
    },
    'zbcsos3r': {
      'es': 'Home',
      'en': '',
    },
  },
  // HostNotification
  {
    'afa4ienp': {
      'es': 'Notifications',
      'en': '',
    },
    '9905mkgm': {
      'es': 'New Booking Received',
      'en': '',
    },
    'g21rdx1q': {
      'es': '1 June  |  09:00 AM',
      'en': '',
    },
    'pa84nh1n': {
      'es': 'You have a new booking request. Check your schedule!\"',
      'en': '',
    },
    '2npsnfii': {
      'es': 'Booking Canceled',
      'en': '',
    },
    'w9pj69yi': {
      'es': 'Today  |  11:25 AM',
      'en': '',
    },
    '29hm5zjq': {
      'es': 'A client has canceled their booking.\"',
      'en': '',
    },
    'wz0ulhqz': {
      'es': 'New Message from Client',
      'en': '',
    },
    'v5125dcw': {
      'es': '28 March  |  15:48 PM',
      'en': '',
    },
    'lbyfzu11': {
      'es': 'You have a new message from a client.\"',
      'en': '',
    },
    'imcqhbb6': {
      'es': 'Payout Processed',
      'en': '',
    },
    'prcvdzgd': {
      'es': '2 March  |  14:41 PM',
      'en': '',
    },
    'l23rn507': {
      'es': 'Your recent payout has been successfully processed.',
      'en': '',
    },
    'o83wyrmu': {
      'es': 'Home',
      'en': '',
    },
  },
  // Allreviews
  {
    'omuz4ztx': {
      'es': 'All reviews',
      'en': '',
    },
    'cx79bahw': {
      'es': '/5',
      'en': '',
    },
    'yw93qo4t': {
      'es': '5',
      'en': '',
    },
    'l2tzx677': {
      'es': '4',
      'en': '',
    },
    'rpj1akkg': {
      'es': '3',
      'en': '',
    },
    '1ti2hbbp': {
      'es': '2',
      'en': '',
    },
    '9l40vioi': {
      'es': '1',
      'en': '',
    },
    'mg5ej30a': {
      'es': 'Home',
      'en': '',
    },
  },
  // SearchSalons
  {
    'go6a76a6': {
      'es': 'New york, street 211...',
      'en': '',
    },
    'esqg2zt2': {
      'es': 'Sort by',
      'en': '',
    },
    'wy88i66j': {
      'es': 'Home',
      'en': '',
    },
  },
  // Login2
  {
    'efejd5lm': {
      'es': '¡Bienvenido de nuevo!',
      'en': 'Welcome Back!',
    },
    'ziut6ltd': {
      'es': 'Inicia sesión para continuar',
      'en': 'Login to continue',
    },
    '3qv97zvv': {
      'es': 'Email',
      'en': '',
    },
    'mb9bz2zl': {
      'es': 'Correo Electronico',
      'en': '',
    },
    'qddv90kv': {
      'es': 'Password',
      'en': '',
    },
    '3jji6qf1': {
      'es': 'Entrar',
      'en': 'Login',
    },
    'f8db1o58': {
      'es': '¿No tienes una cuenta?',
      'en': 'Don\'t have an account?',
    },
    'x4evd2b4': {
      'es': 'Registrarse',
      'en': 'Sign up',
    },
    'f2ifae8a': {
      'es': 'o',
      'en': 'or',
    },
    'igoqs37t': {
      'es': 'Iniciar sesión con Apple',
      'en': 'Sign in with Apple',
    },
    '49k5piwq': {
      'es': 'Continuar con Google',
      'en': 'Continue with Google',
    },
    '1rsa6dcq': {
      'es': 'Continue with Facebook',
      'en': '',
    },
    '8k3bhrl6': {
      'es': 'Home',
      'en': '',
    },
  },
  // Loading
  {
    'calsbwgd': {
      'es': 'Signing in...',
      'en': '',
    },
  },
  // Navbar
  {
    'icrzi0q1': {
      'es': 'Home',
      'en': '',
    },
    'at0k2g8u': {
      'es': 'Booking',
      'en': '',
    },
    'xkdqyufz': {
      'es': 'Saved',
      'en': '',
    },
    'l48sajie': {
      'es': 'Message',
      'en': '',
    },
    'dacxqstp': {
      'es': 'Profile',
      'en': '',
    },
  },
  // SalonsCard
  {
    'rws9vyal': {
      'es': 'No ratings yet',
      'en': '',
    },
  },
  // EmptyFavorites
  {
    'e9jl833s': {
      'es': 'No favorites',
      'en': '',
    },
    'qom47fvf': {
      'es': 'Your favorites list is empty. Let\'s fill it up!',
      'en': '',
    },
    'bafofnbz': {
      'es': 'Start searching',
      'en': '',
    },
  },
  // UploadImage
  {
    'yej03vwp': {
      'es': 'Take a picture',
      'en': '',
    },
    'zygriama': {
      'es': 'Upload from library',
      'en': '',
    },
    'qg0zghlb': {
      'es': 'Cancel',
      'en': '',
    },
  },
  // Terminate
  {
    'bast186d': {
      'es': 'Terminate all other sessions',
      'en': '',
    },
    '4qg6b831': {
      'es': 'Are you sure you want to terminate all other sessions?',
      'en': '',
    },
    'hsv0gxpl': {
      'es': 'Cancel',
      'en': '',
    },
    'aifetxl4': {
      'es': 'Terminate',
      'en': '',
    },
  },
  // DeleteAccount
  {
    'zec9llgl': {
      'es': 'Delete account',
      'en': '',
    },
    'koskc7sf': {
      'es': 'This action is permanent and cannot be undone.',
      'en': '',
    },
    'dfzt237s': {
      'es': 'Cancel',
      'en': '',
    },
    'rjqmsd5g': {
      'es': 'Delete',
      'en': '',
    },
  },
  // Logout
  {
    '5wjwfyj1': {
      'es': 'Logout',
      'en': '',
    },
    'rstye3tl': {
      'es': 'Are you sure you want to log out ?',
      'en': '',
    },
    '17xt980z': {
      'es': 'Cancel',
      'en': '',
    },
    'zplgnmox': {
      'es': 'Logout',
      'en': '',
    },
  },
  // CitySelect
  {
    'hejr2da1': {
      'es': 'Location',
      'en': '',
    },
    '2lzw9j9y': {
      'es': 'City, zip code, region or country',
      'en': '',
    },
  },
  // SalonTypeSelect
  {
    'qg4nvx85': {
      'es': 'Select salon type',
      'en': '',
    },
  },
  // BookingCard
  {
    'o2wveivj': {
      'es': 'Services: ',
      'en': '',
    },
    'ms8a99nb': {
      'es': 'Duration:',
      'en': '',
    },
    'q32ymm6v': {
      'es': 'See details',
      'en': '',
    },
    'pbdybp25': {
      'es': 'See details',
      'en': '',
    },
    'w7xelawp': {
      'es': 'Date',
      'en': '',
    },
    'axwy046k': {
      'es': 'Total amount',
      'en': '',
    },
    '33kue2gq': {
      'es': 'Cancel',
      'en': '',
    },
    'ztz0bcfc': {
      'es': 'Reschedule',
      'en': '',
    },
  },
  // WorkHoursFrom
  {
    't9muyygp': {
      'es': 'Opening hours',
      'en': '',
    },
  },
  // WorkHoursTill
  {
    'mwtphn6w': {
      'es': 'Closing hours',
      'en': '',
    },
  },
  // ServiceBookCard
  {
    '0x072a2d': {
      'es': 'Book',
      'en': '',
    },
  },
  // DeleteCart
  {
    '3uwa27ie': {
      'es': 'Are you sure you want to leave this booking ?',
      'en': '',
    },
    '81uq2i1s': {
      'es': 'All selections will be lost.',
      'en': '',
    },
    'ckuba3fd': {
      'es': 'Cancel',
      'en': '',
    },
    'e1bh89yw': {
      'es': 'Yes, exit',
      'en': '',
    },
  },
  // ConfirmLoading
  {
    'ew7muak8': {
      'es': 'Confirming...',
      'en': '',
    },
  },
  // DeleteBooking
  {
    '7xhsb5r7': {
      'es': 'Cancel Booking',
      'en': '',
    },
    'z1ogbdz6': {
      'es': 'Are you sure you want to cancel your booking ?',
      'en': '',
    },
    'grdbwdxg': {
      'es': 'Cancel',
      'en': '',
    },
    'oykhwifd': {
      'es': 'Yes, Cancel',
      'en': '',
    },
  },
  // SuccessfullyDeleted
  {
    'o50uo8hw': {
      'es': 'Booking has been cancelled!',
      'en': '',
    },
    'huk57rlp': {
      'es': 'You have successfully cancelled your booking.',
      'en': '',
    },
    'e2r2xq73': {
      'es': 'OK',
      'en': '',
    },
  },
  // RescheduleorDelete
  {
    'iw9wo7fm': {
      'es': 'Reschedule',
      'en': '',
    },
    'ya9mvge7': {
      'es': 'Cancel booking',
      'en': '',
    },
    '44j517ed': {
      'es': 'Cancel',
      'en': '',
    },
  },
  // SuccessRescheduled
  {
    '7gt90ps1': {
      'es': 'Schedule has been changed!',
      'en': '',
    },
    'sx412j0a': {
      'es': 'You have successfully changed your schedule.',
      'en': '',
    },
    '3w15tz6l': {
      'es': 'OK',
      'en': '',
    },
  },
  // AddServices
  {
    '6n95ey1f': {
      'es': 'Add new service',
      'en': '',
    },
    'qh81evqq': {
      'es': 'Service name',
      'en': '',
    },
    '64mbmww4': {
      'es': 'Service price',
      'en': '',
    },
    'p66bfr5p': {
      'es': 'Select duration',
      'en': '',
    },
    'aimlj66v': {
      'es': 'Cancel',
      'en': '',
    },
    'bb8ek4ug': {
      'es': 'Save',
      'en': '',
    },
  },
  // SelectDurations
  {
    'r1k6e28v': {
      'es': 'Select Durations',
      'en': '',
    },
    'ovyiql22': {
      'es': 'Save',
      'en': '',
    },
  },
  // UpcomingBooking
  {
    'szdunxhw': {
      'es': 'Date',
      'en': '',
    },
    'iseejljq': {
      'es': 'Total amount',
      'en': '',
    },
  },
  // SelectCategory
  {
    'oaz8e6zd': {
      'es': 'Select service category',
      'en': '',
    },
    '57s8h1p9': {
      'es': 'Search service category',
      'en': '',
    },
    'gq9ku3fp': {
      'es': 'Save',
      'en': '',
    },
  },
  // DeleteService
  {
    '7vl6xlaj': {
      'es': 'Are you sure you want to delete this service?',
      'en': '',
    },
    'xk9tu2vs': {
      'es': 'Cancel',
      'en': '',
    },
    's6l4tkov': {
      'es': 'Yes, delete',
      'en': '',
    },
  },
  // EditService
  {
    'ayjkj99f': {
      'es': 'Edit service',
      'en': '',
    },
    'h100hw5o': {
      'es': 'Service name',
      'en': '',
    },
    '64wzgybt': {
      'es': 'Service price',
      'en': '',
    },
    'n4sq2yih': {
      'es': 'Cancel',
      'en': '',
    },
    'cr8x4dhb': {
      'es': 'Save',
      'en': '',
    },
  },
  // SelectPositions
  {
    'ox3fz1o4': {
      'es': 'Select Position',
      'en': '',
    },
  },
  // AddedTeamCard
  {
    'irsnyog9': {
      'es': 'Delete',
      'en': '',
    },
  },
  // DeleteTeamMember
  {
    'o15exvap': {
      'es': 'Are you sure you want to delete this team member?',
      'en': '',
    },
    'tflyvfxo': {
      'es': 'Cancel',
      'en': '',
    },
    '6qmv4oci': {
      'es': 'Yes, delete',
      'en': '',
    },
  },
  // AddNewMember
  {
    '3vzu16b8': {
      'es': 'Add new member',
      'en': '',
    },
    '8ahan7qg': {
      'es': 'Name',
      'en': '',
    },
    'xxievtoy': {
      'es': 'Name',
      'en': '',
    },
    'w2vhe3yj': {
      'es': 'Save',
      'en': '',
    },
  },
  // Uploading
  {
    'r1ex884b': {
      'es': 'Uploading image...',
      'en': '',
    },
  },
  // Publish
  {
    'r1yecc5h': {
      'es': 'Publish',
      'en': '',
    },
    '9554t2td': {
      'es': 'Are you sure you want to publish this salon?',
      'en': '',
    },
    'tjfy4t6t': {
      'es': 'Cancel',
      'en': '',
    },
    'v24646ly': {
      'es': 'Publish',
      'en': '',
    },
  },
  // PublishingLoading
  {
    'e0zxzc5h': {
      'es': 'Publishing...',
      'en': '',
    },
  },
  // EmptyUpcomingBooking
  {
    'npoctp80': {
      'es': 'No upcoming bookings',
      'en': '',
    },
    'nxlls9pd': {
      'es': 'All your bookings willl appear when you book.',
      'en': '',
    },
    '96a6v79e': {
      'es': 'Search salons',
      'en': '',
    },
  },
  // HostNavbar
  {
    'tozvngr6': {
      'es': 'Home',
      'en': '',
    },
    'y2n114na': {
      'es': 'Bookings',
      'en': '',
    },
    '58o9o3eh': {
      'es': 'Chats',
      'en': '',
    },
    'mmkgx4f6': {
      'es': 'Profile',
      'en': '',
    },
  },
  // HostChatCard
  {
    'qksqquky': {
      'es': '1',
      'en': '',
    },
  },
  // UpcomingClientBookings
  {
    '63nhfiwf': {
      'es': 'Date',
      'en': '',
    },
    'led2kpgw': {
      'es': 'Total amount',
      'en': '',
    },
  },
  // ClientChatCard
  {
    '3s9dd7zc': {
      'es': '1',
      'en': '',
    },
  },
  // FilterTypes
  {
    'q3jqrvmv': {
      'es': 'Salon type',
      'en': '',
    },
    'vcan7xbe': {
      'es': 'Apply',
      'en': '',
    },
  },
  // FilterPrice
  {
    '28ysbr5o': {
      'es': 'Price',
      'en': '',
    },
    'xs9vnt1j': {
      'es': 'Maximum price',
      'en': '',
    },
    'xmoe8yxr': {
      'es': 'Clear filter',
      'en': '',
    },
    'egcvo83s': {
      'es': 'Apply',
      'en': '',
    },
  },
  // NoSalonFound
  {
    'nzs7i52z': {
      'es': 'No salon found',
      'en': '',
    },
    'sea1luhk': {
      'es': 'Try adjusting your search or filter to find a salon',
      'en': '',
    },
  },
  // FilterRatings
  {
    'iqhfrfrv': {
      'es': 'Ratings',
      'en': '',
    },
    'muhdk24m': {
      'es': 'Apply',
      'en': '',
    },
  },
  // EmptyChat
  {
    'dl935lye': {
      'es': 'No chats yet',
      'en': '',
    },
    'xvif3obx': {
      'es': 'Book an appointment to start chatting \nwith the salon',
      'en': '',
    },
    'zcgjct2p': {
      'es': 'Go to bookings',
      'en': '',
    },
  },
  // EmptyChatHost
  {
    'gpajt1qt': {
      'es': 'No chats yet',
      'en': '',
    },
    'l50ncasp': {
      'es': 'Once clients message you, their chats will \nappear here.',
      'en': '',
    },
  },
  // HosteditBooking
  {
    'u3r23hgj': {
      'es': 'Mark as completed',
      'en': '',
    },
    '3adq4yxv': {
      'es': 'Mark as Upcoming',
      'en': '',
    },
    'qvm054j9': {
      'es': 'Cancel booking',
      'en': '',
    },
    '1h8g7hak': {
      'es': 'Cancel',
      'en': '',
    },
  },
  // HostBookingCard
  {
    'b52do56y': {
      'es': 'Date',
      'en': '',
    },
    'ha3ymm5s': {
      'es': 'Total amount',
      'en': '',
    },
    'f0u73r60': {
      'es': 'See details',
      'en': '',
    },
  },
  // HostEmptyBookingStatus
  {
    '562iyfp4': {
      'es': 'No bookings found.',
      'en': '',
    },
    '4nrw991f': {
      'es': 'Bookings in this status will show up \nhere once available.',
      'en': '',
    },
  },
  // EditChat
  {
    'nx9bu33c': {
      'es': 'Clear chat',
      'en': '',
    },
    '6ssp1r9l': {
      'es': 'Export chat history',
      'en': '',
    },
    '5c8ieiv2': {
      'es': 'Delete chat',
      'en': '',
    },
    'y8bq7epz': {
      'es': 'Cancel',
      'en': '',
    },
  },
  // DeleteChat
  {
    'nu375i3d': {
      'es': 'Are you sure you want to delete the chat?',
      'en': '',
    },
    'wp3ewykq': {
      'es': 'This action cannot be undone.',
      'en': '',
    },
    'yfp2fn7a': {
      'es': 'Cancel',
      'en': '',
    },
    '7xst8stv': {
      'es': 'Delete',
      'en': '',
    },
  },
  // ClearHistoryChat
  {
    'eypqq4do': {
      'es': 'Clear all messages in this chat?',
      'en': '',
    },
    'giz9p4ve': {
      'es': 'This will remove all conversation history.',
      'en': '',
    },
    '8bqz33f6': {
      'es': 'Cancel',
      'en': '',
    },
    'wt5b841g': {
      'es': 'Clear',
      'en': '',
    },
  },
  // EmptyMessages
  {
    'g5nrj7j7': {
      'es': 'No messages here yet...',
      'en': '',
    },
    '8s2swowc': {
      'es': 'Send a message to begin chatting.',
      'en': '',
    },
  },
  // HostEditService
  {
    'cpumatk9': {
      'es': 'Edit service',
      'en': '',
    },
    'qlns3dpx': {
      'es': 'Service name',
      'en': '',
    },
    'hs0xuak2': {
      'es': 'Service price',
      'en': '',
    },
    'nzwak3y7': {
      'es': 'Cancel',
      'en': '',
    },
    'e5lgoj7w': {
      'es': 'Save',
      'en': '',
    },
  },
  // HostDeleteService
  {
    'n7zs1w43': {
      'es': 'Are you sure you want to delete this service?',
      'en': '',
    },
    'sqlbr2ld': {
      'es': 'Cancel',
      'en': '',
    },
    'j67ofo01': {
      'es': 'Yes, delete',
      'en': '',
    },
  },
  // HostTeamCard
  {
    'pq4elv6x': {
      'es': 'Delete',
      'en': '',
    },
  },
  // HostDeleteTeam
  {
    '9mngc8xi': {
      'es': 'Are you sure you want to delete this team member?',
      'en': '',
    },
    'gtmwfxca': {
      'es': 'Cancel',
      'en': '',
    },
    '3e4mao6w': {
      'es': 'Yes, delete',
      'en': '',
    },
  },
  // HostAddTeam
  {
    'ix59pxxu': {
      'es': 'Add new member',
      'en': '',
    },
    'vlhn2oaf': {
      'es': 'Name',
      'en': '',
    },
    'l61imh0l': {
      'es': 'Name',
      'en': '',
    },
    '6ovi6xvt': {
      'es': 'Save',
      'en': '',
    },
  },
  // HostAddService
  {
    '793ai8op': {
      'es': 'Add new service',
      'en': '',
    },
    '6255scm1': {
      'es': 'Service name',
      'en': '',
    },
    '3mqy9ttu': {
      'es': 'Service price',
      'en': '',
    },
    '5ota8qo3': {
      'es': 'Select duration',
      'en': '',
    },
    '2ir3unoo': {
      'es': 'Cancel',
      'en': '',
    },
    'hw47zttw': {
      'es': 'Save',
      'en': '',
    },
  },
  // Review
  {
    '7vh9j10m': {
      'es': 'How would you rate ',
      'en': '',
    },
    'tkti29v7': {
      'es':
          'Your opinion matters. Share your thoughts about your recent service.',
      'en': '',
    },
    'ah4vagpi': {
      'es':
          'By submitting your review, you consent to disclose your name and that you are a customer of SheBeauty.',
      'en': '',
    },
    'bcszay6q': {
      'es': 'Cancel',
      'en': '',
    },
    'tj7fdx6v': {
      'es': 'Leave a review',
      'en': '',
    },
  },
  // EditReview
  {
    'scz7ssno': {
      'es': 'How would you rate ',
      'en': '',
    },
    'qy3lvqam': {
      'es':
          'Your opinion matters. Share your thoughts about your recent service.',
      'en': '',
    },
    'mg6oipzg': {
      'es':
          'By submitting your review, you consent to disclose your name and that you are a customer of SheBeauty.',
      'en': '',
    },
    'a357if04': {
      'es': 'Cancel',
      'en': '',
    },
    'qxg235nv': {
      'es': 'Save',
      'en': '',
    },
  },
  // EmptyUpcome
  {
    '144qodvb': {
      'es': 'No bookings yet.',
      'en': '',
    },
    'wuryllf9': {
      'es': 'You haven’t received any bookings yet. \nStay tuned!',
      'en': '',
    },
  },
  // FilterLocations
  {
    '5axaob8u': {
      'es': 'Locations',
      'en': '',
    },
    'zsswiu5z': {
      'es': 'Apply',
      'en': '',
    },
  },
  // Miscellaneous
  {
    '5boip34c': {
      'es': '',
      'en': '',
    },
    'q0hh1580': {
      'es': '',
      'en': '',
    },
    '7rw92ifc': {
      'es': '',
      'en': '',
    },
    'vib23636': {
      'es': '',
      'en': '',
    },
    '2c36v26x': {
      'es': '',
      'en': '',
    },
    'fvl6qvey': {
      'es': '',
      'en': '',
    },
    'y6eemjx2': {
      'es': '',
      'en': '',
    },
    '4c8424gz': {
      'es': '',
      'en': '',
    },
    '3lep5kao': {
      'es': '',
      'en': '',
    },
    'xopsabzl': {
      'es': '',
      'en': '',
    },
    '6etl8225': {
      'es': '',
      'en': '',
    },
    '35fohrps': {
      'es': '',
      'en': '',
    },
    'atoowaqq': {
      'es': '',
      'en': '',
    },
    '1yket0xm': {
      'es': '',
      'en': '',
    },
    'ng4m84ai': {
      'es': '',
      'en': '',
    },
    '7snbvdyi': {
      'es': '',
      'en': '',
    },
    'h28o5akf': {
      'es': '',
      'en': '',
    },
    'x9lg6fx4': {
      'es': '',
      'en': '',
    },
    'th9ifk4r': {
      'es': '',
      'en': '',
    },
    'eccmmou2': {
      'es': '',
      'en': '',
    },
    'sudf8pzf': {
      'es': '',
      'en': '',
    },
    'suh8kztw': {
      'es': '',
      'en': '',
    },
    'oa2xsf6k': {
      'es': '',
      'en': '',
    },
    '8pjw6e0n': {
      'es': '',
      'en': '',
    },
    'lu65d5ef': {
      'es': '',
      'en': '',
    },
    'occab163': {
      'es': '',
      'en': '',
    },
    '4efv1tst': {
      'es': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
