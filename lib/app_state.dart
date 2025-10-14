import 'package:flutter/material.dart';
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _Categories = prefs
              .getStringList('ff_Categories')
              ?.map((x) {
                try {
                  return CategoriesStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _Categories;
    });
    _safeInit(() {
      _languages = prefs
              .getStringList('ff_languages')
              ?.map((x) {
                try {
                  return LanguagesStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _languages;
    });
    _safeInit(() {
      _FAQ = prefs
              .getStringList('ff_FAQ')
              ?.map((x) {
                try {
                  return FaqStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _FAQ;
    });
    _safeInit(() {
      _Cities = prefs.getStringList('ff_Cities') ?? _Cities;
    });
    _safeInit(() {
      _workHours = prefs
              .getStringList('ff_workHours')
              ?.map((x) {
                try {
                  return WorkHoursStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _workHours;
    });
    _safeInit(() {
      _salonTypes = prefs.getStringList('ff_salonTypes') ?? _salonTypes;
    });
    _safeInit(() {
      _Hours = prefs.getStringList('ff_Hours') ?? _Hours;
    });
    _safeInit(() {
      _reasonsToDelete =
          prefs.getStringList('ff_reasonsToDelete') ?? _reasonsToDelete;
    });
    _safeInit(() {
      _reschedule = prefs.getStringList('ff_reschedule') ?? _reschedule;
    });
    _safeInit(() {
      _serviceCategories =
          prefs.getStringList('ff_serviceCategories') ?? _serviceCategories;
    });
    _safeInit(() {
      _SERVICES = prefs
              .getStringList('ff_SERVICES')
              ?.map((x) {
                try {
                  return ServicesStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _SERVICES;
    });
    _safeInit(() {
      _serviceDurations =
          prefs.getStringList('ff_serviceDurations') ?? _serviceDurations;
    });
    _safeInit(() {
      _TEAM = prefs
              .getStringList('ff_TEAM')
              ?.map((x) {
                try {
                  return TeamStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _TEAM;
    });
    _safeInit(() {
      _Positions = prefs.getStringList('ff_Positions') ?? _Positions;
    });
    _safeInit(() {
      _uploadedImagesSalon =
          prefs.getStringList('ff_uploadedImagesSalon') ?? _uploadedImagesSalon;
    });
    _safeInit(() {
      _barLabels = prefs.getStringList('ff_barLabels') ?? _barLabels;
    });
    _safeInit(() {
      _values = prefs.getStringList('ff_values')?.map(double.parse).toList() ??
          _values;
    });
    _safeInit(() {
      _Payments = prefs
              .getStringList('ff_Payments')
              ?.map((x) {
                try {
                  return PaymentsStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _Payments;
    });
    _safeInit(() {
      _ModalDates = prefs.getStringList('ff_ModalDates') ?? _ModalDates;
    });
    _safeInit(() {
      _CART =
          prefs.getStringList('ff_CART')?.map((path) => path.ref).toList() ??
              _CART;
    });
    _safeInit(() {
      _ratings = prefs.getStringList('ff_ratings')?.map(int.parse).toList() ??
          _ratings;
    });
    _safeInit(() {
      _Sorts = prefs.getStringList('ff_Sorts') ?? _Sorts;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  int _navbar = 0;
  int get navbar => _navbar;
  set navbar(int value) {
    _navbar = value;
  }

  List<CategoriesStruct> _Categories = [
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"Hair & Styling\",\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/2hz637me0tes/hairImg.png\",\"type\":\"Hair Salon\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"Eyebrows & Eyelashes\",\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/4y8ltvwn1mat/eyeb.png\",\"type\":\"Eyebrow\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"Nails\",\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/6rufkxg7sfns/nails.png\",\"type\":\"Nail Salon\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"Hair removal\",\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/8xd7xdyg7oki/hair.png\",\"type\":\"Waxing Salon\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"Makeup\",\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/1g1m1gh93gpq/make.png\",\"type\":\"Beauty Salon\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"Barbering\",\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/y90is53chi8v/barber.png\",\"type\":\"Barber\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"Tatoo & piercing\",\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/vsmlcm35d82b/tatoo.png\",\"type\":\"Tattoo Studio\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"Injectables & fillers\",\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/30im5wv33k9f/injection.png\",\"type\":\"Cosmetics\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"Massage\",\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/w51dyxqs3fn9/masaj.png\",\"type\":\"Massage\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"Body\",\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/naih3d7dmcc6/body.png\",\"type\":\"Skincare Clinic\"}'))
  ];
  List<CategoriesStruct> get Categories => _Categories;
  set Categories(List<CategoriesStruct> value) {
    _Categories = value;
    prefs.setStringList(
        'ff_Categories', value.map((x) => x.serialize()).toList());
  }

  void addToCategories(CategoriesStruct value) {
    Categories.add(value);
    prefs.setStringList(
        'ff_Categories', _Categories.map((x) => x.serialize()).toList());
  }

  void removeFromCategories(CategoriesStruct value) {
    Categories.remove(value);
    prefs.setStringList(
        'ff_Categories', _Categories.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromCategories(int index) {
    Categories.removeAt(index);
    prefs.setStringList(
        'ff_Categories', _Categories.map((x) => x.serialize()).toList());
  }

  void updateCategoriesAtIndex(
    int index,
    CategoriesStruct Function(CategoriesStruct) updateFn,
  ) {
    Categories[index] = updateFn(_Categories[index]);
    prefs.setStringList(
        'ff_Categories', _Categories.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInCategories(int index, CategoriesStruct value) {
    Categories.insert(index, value);
    prefs.setStringList(
        'ff_Categories', _Categories.map((x) => x.serialize()).toList());
  }

  bool _updater = false;
  bool get updater => _updater;
  set updater(bool value) {
    _updater = value;
  }

  String _selectedGender = '';
  String get selectedGender => _selectedGender;
  set selectedGender(String value) {
    _selectedGender = value;
  }

  bool _appointmentNotification = true;
  bool get appointmentNotification => _appointmentNotification;
  set appointmentNotification(bool value) {
    _appointmentNotification = value;
  }

  bool _chatNotification = true;
  bool get chatNotification => _chatNotification;
  set chatNotification(bool value) {
    _chatNotification = value;
  }

  bool _salonActivity = false;
  bool get salonActivity => _salonActivity;
  set salonActivity(bool value) {
    _salonActivity = value;
  }

  bool _promotions = false;
  bool get promotions => _promotions;
  set promotions(bool value) {
    _promotions = value;
  }

  bool _biometricID = true;
  bool get biometricID => _biometricID;
  set biometricID(bool value) {
    _biometricID = value;
  }

  bool _faceId = false;
  bool get faceId => _faceId;
  set faceId(bool value) {
    _faceId = value;
  }

  bool _googleAuth = false;
  bool get googleAuth => _googleAuth;
  set googleAuth(bool value) {
    _googleAuth = value;
  }

  List<LanguagesStruct> _languages = [
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"English\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/75og0s664nl1/eng.webp\"}')),
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"German\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/84uj1xx4yfza/german.png\"}')),
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"French\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/chedtphlfyhd/french.png\"}')),
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"Japanese\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/h9ykespovl5t/jap.png\"}')),
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"Spanish\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/eim7ul0w1lzt/span.webp\"}')),
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"Portugees\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/xgyvua3pi89e/portuges.webp\"}'))
  ];
  List<LanguagesStruct> get languages => _languages;
  set languages(List<LanguagesStruct> value) {
    _languages = value;
    prefs.setStringList(
        'ff_languages', value.map((x) => x.serialize()).toList());
  }

  void addToLanguages(LanguagesStruct value) {
    languages.add(value);
    prefs.setStringList(
        'ff_languages', _languages.map((x) => x.serialize()).toList());
  }

  void removeFromLanguages(LanguagesStruct value) {
    languages.remove(value);
    prefs.setStringList(
        'ff_languages', _languages.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromLanguages(int index) {
    languages.removeAt(index);
    prefs.setStringList(
        'ff_languages', _languages.map((x) => x.serialize()).toList());
  }

  void updateLanguagesAtIndex(
    int index,
    LanguagesStruct Function(LanguagesStruct) updateFn,
  ) {
    languages[index] = updateFn(_languages[index]);
    prefs.setStringList(
        'ff_languages', _languages.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInLanguages(int index, LanguagesStruct value) {
    languages.insert(index, value);
    prefs.setStringList(
        'ff_languages', _languages.map((x) => x.serialize()).toList());
  }

  String _selectedLang = 'English';
  String get selectedLang => _selectedLang;
  set selectedLang(String value) {
    _selectedLang = value;
  }

  bool _isSystem = false;
  bool get isSystem => _isSystem;
  set isSystem(bool value) {
    _isSystem = value;
  }

  List<FaqStruct> _FAQ = [
    FaqStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\"What is SheBeauty?\",\"Description\":\"SheBeauty is a beauty appointment app that connects women with trusted salons and beauty professionals nearby. Book services, chat, and get pampered — all in one place.\"}')),
    FaqStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\"How do I book an appointment?\",\"Description\":\"Simply choose a salon or beauty expert, select your preferred service, date, and time, then confirm your booking — it’s that easy!\"}')),
    FaqStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\" Can I become a service provider on SheBeauty?\",\"Description\":\"Yes! Every user starts as a client. You can switch to a seller (beauty expert) from your profile and start offering your services.\"}')),
    FaqStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\" Is it free to use SheBeauty?\",\"Description\":\"Yes, SheBeauty is free to download and use. You only pay for the services you book.\"}')),
    FaqStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\" Can I chat with salons before booking?\",\"Description\":\"Absolutely! SheBeauty allows real-time chat so you can ask questions and confirm details before making a decision.\"}')),
    FaqStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\" How do I know if a salon is open right now?\",\"Description\":\"Each salon profile shows its working hours and whether it’s currently open or closed, so you can plan accordingly.\"}')),
    FaqStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\"How do I cancel or reschedule an appointment?\",\"Description\":\"Go to “My Bookings”, select the appointment, and choose Cancel or Reschedule. Make sure to check the salon\'s cancellation policy.\"}')),
    FaqStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\"How do I favorite a salon or service?\",\"Description\":\"Tap the heart icon ❤️ on a salon or service to add it to your favorites for quick access later.\"}')),
    FaqStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\"Is my personal information safe on SheBeauty?\",\"Description\":\"Yes, we take your privacy seriously. All your data is securely stored, and chats are encrypted for your protection.\"}')),
    FaqStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\" Can I rate and review salons?\",\"Description\":\"Definitely! After your appointment, you’ll be able to leave a review and rate your experience to help others in the SheBeauty community.\"}'))
  ];
  List<FaqStruct> get FAQ => _FAQ;
  set FAQ(List<FaqStruct> value) {
    _FAQ = value;
    prefs.setStringList('ff_FAQ', value.map((x) => x.serialize()).toList());
  }

  void addToFAQ(FaqStruct value) {
    FAQ.add(value);
    prefs.setStringList('ff_FAQ', _FAQ.map((x) => x.serialize()).toList());
  }

  void removeFromFAQ(FaqStruct value) {
    FAQ.remove(value);
    prefs.setStringList('ff_FAQ', _FAQ.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromFAQ(int index) {
    FAQ.removeAt(index);
    prefs.setStringList('ff_FAQ', _FAQ.map((x) => x.serialize()).toList());
  }

  void updateFAQAtIndex(
    int index,
    FaqStruct Function(FaqStruct) updateFn,
  ) {
    FAQ[index] = updateFn(_FAQ[index]);
    prefs.setStringList('ff_FAQ', _FAQ.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInFAQ(int index, FaqStruct value) {
    FAQ.insert(index, value);
    prefs.setStringList('ff_FAQ', _FAQ.map((x) => x.serialize()).toList());
  }

  int _FAQIndex = 0;
  int get FAQIndex => _FAQIndex;
  set FAQIndex(int value) {
    _FAQIndex = value;
  }

  List<String> _Cities = [
    'New York City',
    'Los Angeles, California',
    'Chicago, Illinois',
    'Houston, Texas',
    'Phoenix, Arizona',
    'Philadelphia, Pennsylvania',
    'San Antonio, Texas',
    'San Diego, California',
    'Dallas, Texas',
    'San Jose, California',
    'Austin, Texas',
    'Jacksonville, Florida',
    'Fort Worth, Texas',
    'Columbus, Ohio',
    'Charlotte, North Carolina',
    'San Francisco, California',
    'Indianapolis, Indiana',
    'Seattle, Washington',
    'Denver, Colorado',
    'Boston, Massachusetts'
  ];
  List<String> get Cities => _Cities;
  set Cities(List<String> value) {
    _Cities = value;
    prefs.setStringList('ff_Cities', value);
  }

  void addToCities(String value) {
    Cities.add(value);
    prefs.setStringList('ff_Cities', _Cities);
  }

  void removeFromCities(String value) {
    Cities.remove(value);
    prefs.setStringList('ff_Cities', _Cities);
  }

  void removeAtIndexFromCities(int index) {
    Cities.removeAt(index);
    prefs.setStringList('ff_Cities', _Cities);
  }

  void updateCitiesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    Cities[index] = updateFn(_Cities[index]);
    prefs.setStringList('ff_Cities', _Cities);
  }

  void insertAtIndexInCities(int index, String value) {
    Cities.insert(index, value);
    prefs.setStringList('ff_Cities', _Cities);
  }

  String _selectedCity = '';
  String get selectedCity => _selectedCity;
  set selectedCity(String value) {
    _selectedCity = value;
  }

  List<WorkHoursStruct> _workHours = [
    WorkHoursStruct.fromSerializableMap(jsonDecode(
        '{\"WeekName\":\"Monday\",\"WorkHours\":\"Hello World\",\"Status\":\"Open\"}')),
    WorkHoursStruct.fromSerializableMap(jsonDecode(
        '{\"WeekName\":\"Tuesday\",\"WorkHours\":\"Hello World\",\"Status\":\"Open\"}')),
    WorkHoursStruct.fromSerializableMap(jsonDecode(
        '{\"WeekName\":\"Wednesday\",\"WorkHours\":\"Hello World\",\"Status\":\"Open\"}')),
    WorkHoursStruct.fromSerializableMap(jsonDecode(
        '{\"WeekName\":\"Thursday\",\"WorkHours\":\"Hello World\",\"Status\":\"Open\"}')),
    WorkHoursStruct.fromSerializableMap(jsonDecode(
        '{\"WeekName\":\"Friday\",\"WorkHours\":\"Hello World\",\"Status\":\"Open\"}')),
    WorkHoursStruct.fromSerializableMap(jsonDecode(
        '{\"WeekName\":\"Saturday\",\"WorkHours\":\"Hello World\",\"Status\":\"Closed\"}')),
    WorkHoursStruct.fromSerializableMap(jsonDecode(
        '{\"WeekName\":\"Sunday\",\"WorkHours\":\"Hello World\",\"Status\":\"Closed\"}'))
  ];
  List<WorkHoursStruct> get workHours => _workHours;
  set workHours(List<WorkHoursStruct> value) {
    _workHours = value;
    prefs.setStringList(
        'ff_workHours', value.map((x) => x.serialize()).toList());
  }

  void addToWorkHours(WorkHoursStruct value) {
    workHours.add(value);
    prefs.setStringList(
        'ff_workHours', _workHours.map((x) => x.serialize()).toList());
  }

  void removeFromWorkHours(WorkHoursStruct value) {
    workHours.remove(value);
    prefs.setStringList(
        'ff_workHours', _workHours.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromWorkHours(int index) {
    workHours.removeAt(index);
    prefs.setStringList(
        'ff_workHours', _workHours.map((x) => x.serialize()).toList());
  }

  void updateWorkHoursAtIndex(
    int index,
    WorkHoursStruct Function(WorkHoursStruct) updateFn,
  ) {
    workHours[index] = updateFn(_workHours[index]);
    prefs.setStringList(
        'ff_workHours', _workHours.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInWorkHours(int index, WorkHoursStruct value) {
    workHours.insert(index, value);
    prefs.setStringList(
        'ff_workHours', _workHours.map((x) => x.serialize()).toList());
  }

  List<String> _salonTypes = [
    'Hair Salon',
    'Nail Salon',
    'Tattoo Studio',
    'Spa ',
    'Beauty Salon',
    'Makeup Studio',
    'Eyebrow ',
    'Massage ',
    'Waxing Salon',
    'Skincare Clinic',
    'Bridal Studio',
    'Piercing Studio',
    'Cosmetics',
    'Barber'
  ];
  List<String> get salonTypes => _salonTypes;
  set salonTypes(List<String> value) {
    _salonTypes = value;
    prefs.setStringList('ff_salonTypes', value);
  }

  void addToSalonTypes(String value) {
    salonTypes.add(value);
    prefs.setStringList('ff_salonTypes', _salonTypes);
  }

  void removeFromSalonTypes(String value) {
    salonTypes.remove(value);
    prefs.setStringList('ff_salonTypes', _salonTypes);
  }

  void removeAtIndexFromSalonTypes(int index) {
    salonTypes.removeAt(index);
    prefs.setStringList('ff_salonTypes', _salonTypes);
  }

  void updateSalonTypesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    salonTypes[index] = updateFn(_salonTypes[index]);
    prefs.setStringList('ff_salonTypes', _salonTypes);
  }

  void insertAtIndexInSalonTypes(int index, String value) {
    salonTypes.insert(index, value);
    prefs.setStringList('ff_salonTypes', _salonTypes);
  }

  String _selectedSalonType = '';
  String get selectedSalonType => _selectedSalonType;
  set selectedSalonType(String value) {
    _selectedSalonType = value;
  }

  int _tabNumber = 1;
  int get tabNumber => _tabNumber;
  set tabNumber(int value) {
    _tabNumber = value;
  }

  int _indexOfImage = 0;
  int get indexOfImage => _indexOfImage;
  set indexOfImage(int value) {
    _indexOfImage = value;
  }

  List<String> _Hours = [
    '00:00 ',
    '01:00',
    '02:00',
    '03:00',
    '04:00',
    '05:00',
    '06:00',
    '07:00',
    '08:00',
    '09:00',
    '10:00',
    '11:00',
    '12:00',
    '13:00',
    '14:00',
    '15:00',
    '16:00',
    '17:00',
    '18:00',
    '19:00',
    '20:00',
    '21:00',
    '22:00',
    '23:00'
  ];
  List<String> get Hours => _Hours;
  set Hours(List<String> value) {
    _Hours = value;
    prefs.setStringList('ff_Hours', value);
  }

  void addToHours(String value) {
    Hours.add(value);
    prefs.setStringList('ff_Hours', _Hours);
  }

  void removeFromHours(String value) {
    Hours.remove(value);
    prefs.setStringList('ff_Hours', _Hours);
  }

  void removeAtIndexFromHours(int index) {
    Hours.removeAt(index);
    prefs.setStringList('ff_Hours', _Hours);
  }

  void updateHoursAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    Hours[index] = updateFn(_Hours[index]);
    prefs.setStringList('ff_Hours', _Hours);
  }

  void insertAtIndexInHours(int index, String value) {
    Hours.insert(index, value);
    prefs.setStringList('ff_Hours', _Hours);
  }

  String _selectedHour = '';
  String get selectedHour => _selectedHour;
  set selectedHour(String value) {
    _selectedHour = value;
  }

  double _TotalSum = 0.0;
  double get TotalSum => _TotalSum;
  set TotalSum(double value) {
    _TotalSum = value;
  }

  String _selectedExpert = 'Any expert';
  String get selectedExpert => _selectedExpert;
  set selectedExpert(String value) {
    _selectedExpert = value;
  }

  DateTime? _selectedDateAppointment =
      DateTime.fromMillisecondsSinceEpoch(1750819560000);
  DateTime? get selectedDateAppointment => _selectedDateAppointment;
  set selectedDateAppointment(DateTime? value) {
    _selectedDateAppointment = value;
  }

  String _selectedTimeSlot = '';
  String get selectedTimeSlot => _selectedTimeSlot;
  set selectedTimeSlot(String value) {
    _selectedTimeSlot = value;
  }

  bool _isFirstTime = false;
  bool get isFirstTime => _isFirstTime;
  set isFirstTime(bool value) {
    _isFirstTime = value;
  }

  double _totalHours = 0.0;
  double get totalHours => _totalHours;
  set totalHours(double value) {
    _totalHours = value;
  }

  List<String> _reasonsToDelete = [
    'Change of Plans',
    'Booked by Mistake',
    'Found a Better Time',
    'No Longer Needed',
    'Salon Too Far',
    'Other'
  ];
  List<String> get reasonsToDelete => _reasonsToDelete;
  set reasonsToDelete(List<String> value) {
    _reasonsToDelete = value;
    prefs.setStringList('ff_reasonsToDelete', value);
  }

  void addToReasonsToDelete(String value) {
    reasonsToDelete.add(value);
    prefs.setStringList('ff_reasonsToDelete', _reasonsToDelete);
  }

  void removeFromReasonsToDelete(String value) {
    reasonsToDelete.remove(value);
    prefs.setStringList('ff_reasonsToDelete', _reasonsToDelete);
  }

  void removeAtIndexFromReasonsToDelete(int index) {
    reasonsToDelete.removeAt(index);
    prefs.setStringList('ff_reasonsToDelete', _reasonsToDelete);
  }

  void updateReasonsToDeleteAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    reasonsToDelete[index] = updateFn(_reasonsToDelete[index]);
    prefs.setStringList('ff_reasonsToDelete', _reasonsToDelete);
  }

  void insertAtIndexInReasonsToDelete(int index, String value) {
    reasonsToDelete.insert(index, value);
    prefs.setStringList('ff_reasonsToDelete', _reasonsToDelete);
  }

  String _selectedReason = 'Change of Plans';
  String get selectedReason => _selectedReason;
  set selectedReason(String value) {
    _selectedReason = value;
  }

  List<String> _reschedule = [
    'Scheduling Conflict',
    'Running Late',
    'Need a Different Time',
    'Personal Reason',
    'Not Feeling Well',
    'Other'
  ];
  List<String> get reschedule => _reschedule;
  set reschedule(List<String> value) {
    _reschedule = value;
    prefs.setStringList('ff_reschedule', value);
  }

  void addToReschedule(String value) {
    reschedule.add(value);
    prefs.setStringList('ff_reschedule', _reschedule);
  }

  void removeFromReschedule(String value) {
    reschedule.remove(value);
    prefs.setStringList('ff_reschedule', _reschedule);
  }

  void removeAtIndexFromReschedule(int index) {
    reschedule.removeAt(index);
    prefs.setStringList('ff_reschedule', _reschedule);
  }

  void updateRescheduleAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    reschedule[index] = updateFn(_reschedule[index]);
    prefs.setStringList('ff_reschedule', _reschedule);
  }

  void insertAtIndexInReschedule(int index, String value) {
    reschedule.insert(index, value);
    prefs.setStringList('ff_reschedule', _reschedule);
  }

  String _selectedRescheduleReason = '';
  String get selectedRescheduleReason => _selectedRescheduleReason;
  set selectedRescheduleReason(String value) {
    _selectedRescheduleReason = value;
  }

  DateTime? _selectedDateReschedule =
      DateTime.fromMillisecondsSinceEpoch(1750819620000);
  DateTime? get selectedDateReschedule => _selectedDateReschedule;
  set selectedDateReschedule(DateTime? value) {
    _selectedDateReschedule = value;
  }

  List<String> _serviceCategories = [
    'Hair',
    'Nails',
    'Makeup',
    'Facial',
    'Massage',
    'Waxing',
    'Threading',
    'Henna',
    'Tattoo',
    'Spa',
    'Skin Care',
    'Body Treatments',
    'Lashes & Brows',
    'Hair Removal',
    'Tanning',
    'Manicure',
    'Pedicure',
    'Bridal Services',
    'Hair Color & Highlights',
    'Hair Styling',
    'Hair Cutting',
    'Hair Treatment',
    'Eyebrows & Eyelashes',
    'Detox & Scrub',
    'Aromatherapy',
    'Microblading',
    'Anti-Aging Treatments',
    'Laser Treatments',
    'Acne Treatments',
    'Personal Grooming'
  ];
  List<String> get serviceCategories => _serviceCategories;
  set serviceCategories(List<String> value) {
    _serviceCategories = value;
    prefs.setStringList('ff_serviceCategories', value);
  }

  void addToServiceCategories(String value) {
    serviceCategories.add(value);
    prefs.setStringList('ff_serviceCategories', _serviceCategories);
  }

  void removeFromServiceCategories(String value) {
    serviceCategories.remove(value);
    prefs.setStringList('ff_serviceCategories', _serviceCategories);
  }

  void removeAtIndexFromServiceCategories(int index) {
    serviceCategories.removeAt(index);
    prefs.setStringList('ff_serviceCategories', _serviceCategories);
  }

  void updateServiceCategoriesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    serviceCategories[index] = updateFn(_serviceCategories[index]);
    prefs.setStringList('ff_serviceCategories', _serviceCategories);
  }

  void insertAtIndexInServiceCategories(int index, String value) {
    serviceCategories.insert(index, value);
    prefs.setStringList('ff_serviceCategories', _serviceCategories);
  }

  List<ServicesStruct> _SERVICES = [];
  List<ServicesStruct> get SERVICES => _SERVICES;
  set SERVICES(List<ServicesStruct> value) {
    _SERVICES = value;
    prefs.setStringList(
        'ff_SERVICES', value.map((x) => x.serialize()).toList());
  }

  void addToSERVICES(ServicesStruct value) {
    SERVICES.add(value);
    prefs.setStringList(
        'ff_SERVICES', _SERVICES.map((x) => x.serialize()).toList());
  }

  void removeFromSERVICES(ServicesStruct value) {
    SERVICES.remove(value);
    prefs.setStringList(
        'ff_SERVICES', _SERVICES.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromSERVICES(int index) {
    SERVICES.removeAt(index);
    prefs.setStringList(
        'ff_SERVICES', _SERVICES.map((x) => x.serialize()).toList());
  }

  void updateSERVICESAtIndex(
    int index,
    ServicesStruct Function(ServicesStruct) updateFn,
  ) {
    SERVICES[index] = updateFn(_SERVICES[index]);
    prefs.setStringList(
        'ff_SERVICES', _SERVICES.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInSERVICES(int index, ServicesStruct value) {
    SERVICES.insert(index, value);
    prefs.setStringList(
        'ff_SERVICES', _SERVICES.map((x) => x.serialize()).toList());
  }

  List<String> _serviceDurations = [
    '15 mins',
    '30 mins',
    '45 mins',
    '1 hr',
    '1 hr 15 mins',
    '1 hr 30 mins',
    '1 hr 45 mins',
    '2 hrs',
    '2 hrs 15 mins',
    '2 hrs 30 mins',
    '2 hrs 45 mins',
    '3 hrs',
    '3 hrs 15 mins',
    '3 hrs 30 mins',
    '3 hrs 45 mins',
    '4 hrs'
  ];
  List<String> get serviceDurations => _serviceDurations;
  set serviceDurations(List<String> value) {
    _serviceDurations = value;
    prefs.setStringList('ff_serviceDurations', value);
  }

  void addToServiceDurations(String value) {
    serviceDurations.add(value);
    prefs.setStringList('ff_serviceDurations', _serviceDurations);
  }

  void removeFromServiceDurations(String value) {
    serviceDurations.remove(value);
    prefs.setStringList('ff_serviceDurations', _serviceDurations);
  }

  void removeAtIndexFromServiceDurations(int index) {
    serviceDurations.removeAt(index);
    prefs.setStringList('ff_serviceDurations', _serviceDurations);
  }

  void updateServiceDurationsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    serviceDurations[index] = updateFn(_serviceDurations[index]);
    prefs.setStringList('ff_serviceDurations', _serviceDurations);
  }

  void insertAtIndexInServiceDurations(int index, String value) {
    serviceDurations.insert(index, value);
    prefs.setStringList('ff_serviceDurations', _serviceDurations);
  }

  String _selectedServiceDuration = '';
  String get selectedServiceDuration => _selectedServiceDuration;
  set selectedServiceDuration(String value) {
    _selectedServiceDuration = value;
  }

  String _selectedCategory = '';
  String get selectedCategory => _selectedCategory;
  set selectedCategory(String value) {
    _selectedCategory = value;
  }

  List<TeamStruct> _TEAM = [];
  List<TeamStruct> get TEAM => _TEAM;
  set TEAM(List<TeamStruct> value) {
    _TEAM = value;
    prefs.setStringList('ff_TEAM', value.map((x) => x.serialize()).toList());
  }

  void addToTEAM(TeamStruct value) {
    TEAM.add(value);
    prefs.setStringList('ff_TEAM', _TEAM.map((x) => x.serialize()).toList());
  }

  void removeFromTEAM(TeamStruct value) {
    TEAM.remove(value);
    prefs.setStringList('ff_TEAM', _TEAM.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromTEAM(int index) {
    TEAM.removeAt(index);
    prefs.setStringList('ff_TEAM', _TEAM.map((x) => x.serialize()).toList());
  }

  void updateTEAMAtIndex(
    int index,
    TeamStruct Function(TeamStruct) updateFn,
  ) {
    TEAM[index] = updateFn(_TEAM[index]);
    prefs.setStringList('ff_TEAM', _TEAM.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInTEAM(int index, TeamStruct value) {
    TEAM.insert(index, value);
    prefs.setStringList('ff_TEAM', _TEAM.map((x) => x.serialize()).toList());
  }

  List<String> _Positions = [
    'Hair Stylist',
    'Makeup Artist',
    'Nail Technician',
    'Massage Therapist',
    'Facial Specialist',
    'Brow Specialist',
    'Lash Technician',
    'Esthetician',
    'Waxing Specialist',
    'Threading Expert',
    'Tattoo Artist',
    'Henna Artist',
    'Spa Therapist',
    'Skin Care Specialist',
    'Hair Colorist',
    'Hair Extension Expert',
    'Receptionist',
    'Salon Manager',
    'Body Contouring Technician',
    'Laser Technician',
    'Bridal Specialist',
    'Pedicurist',
    'Manicurist',
    'Beauty Consultant',
    'Cosmetologist'
  ];
  List<String> get Positions => _Positions;
  set Positions(List<String> value) {
    _Positions = value;
    prefs.setStringList('ff_Positions', value);
  }

  void addToPositions(String value) {
    Positions.add(value);
    prefs.setStringList('ff_Positions', _Positions);
  }

  void removeFromPositions(String value) {
    Positions.remove(value);
    prefs.setStringList('ff_Positions', _Positions);
  }

  void removeAtIndexFromPositions(int index) {
    Positions.removeAt(index);
    prefs.setStringList('ff_Positions', _Positions);
  }

  void updatePositionsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    Positions[index] = updateFn(_Positions[index]);
    prefs.setStringList('ff_Positions', _Positions);
  }

  void insertAtIndexInPositions(int index, String value) {
    Positions.insert(index, value);
    prefs.setStringList('ff_Positions', _Positions);
  }

  String _selectedPosition = '';
  String get selectedPosition => _selectedPosition;
  set selectedPosition(String value) {
    _selectedPosition = value;
  }

  List<String> _uploadedImagesSalon = [];
  List<String> get uploadedImagesSalon => _uploadedImagesSalon;
  set uploadedImagesSalon(List<String> value) {
    _uploadedImagesSalon = value;
    prefs.setStringList('ff_uploadedImagesSalon', value);
  }

  void addToUploadedImagesSalon(String value) {
    uploadedImagesSalon.add(value);
    prefs.setStringList('ff_uploadedImagesSalon', _uploadedImagesSalon);
  }

  void removeFromUploadedImagesSalon(String value) {
    uploadedImagesSalon.remove(value);
    prefs.setStringList('ff_uploadedImagesSalon', _uploadedImagesSalon);
  }

  void removeAtIndexFromUploadedImagesSalon(int index) {
    uploadedImagesSalon.removeAt(index);
    prefs.setStringList('ff_uploadedImagesSalon', _uploadedImagesSalon);
  }

  void updateUploadedImagesSalonAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    uploadedImagesSalon[index] = updateFn(_uploadedImagesSalon[index]);
    prefs.setStringList('ff_uploadedImagesSalon', _uploadedImagesSalon);
  }

  void insertAtIndexInUploadedImagesSalon(int index, String value) {
    uploadedImagesSalon.insert(index, value);
    prefs.setStringList('ff_uploadedImagesSalon', _uploadedImagesSalon);
  }

  String _SalonName = '';
  String get SalonName => _SalonName;
  set SalonName(String value) {
    _SalonName = value;
  }

  String _SalonDescription = '';
  String get SalonDescription => _SalonDescription;
  set SalonDescription(String value) {
    _SalonDescription = value;
  }

  String _salonLocation = '';
  String get salonLocation => _salonLocation;
  set salonLocation(String value) {
    _salonLocation = value;
  }

  List<String> _barLabels = ['March', 'April', 'May', 'June', 'July', 'August'];
  List<String> get barLabels => _barLabels;
  set barLabels(List<String> value) {
    _barLabels = value;
    prefs.setStringList('ff_barLabels', value);
  }

  void addToBarLabels(String value) {
    barLabels.add(value);
    prefs.setStringList('ff_barLabels', _barLabels);
  }

  void removeFromBarLabels(String value) {
    barLabels.remove(value);
    prefs.setStringList('ff_barLabels', _barLabels);
  }

  void removeAtIndexFromBarLabels(int index) {
    barLabels.removeAt(index);
    prefs.setStringList('ff_barLabels', _barLabels);
  }

  void updateBarLabelsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    barLabels[index] = updateFn(_barLabels[index]);
    prefs.setStringList('ff_barLabels', _barLabels);
  }

  void insertAtIndexInBarLabels(int index, String value) {
    barLabels.insert(index, value);
    prefs.setStringList('ff_barLabels', _barLabels);
  }

  List<double> _values = [420.0, 800.0, 150.0, 200.0, 1200.0, 900.0, 500.0];
  List<double> get values => _values;
  set values(List<double> value) {
    _values = value;
    prefs.setStringList('ff_values', value.map((x) => x.toString()).toList());
  }

  void addToValues(double value) {
    values.add(value);
    prefs.setStringList('ff_values', _values.map((x) => x.toString()).toList());
  }

  void removeFromValues(double value) {
    values.remove(value);
    prefs.setStringList('ff_values', _values.map((x) => x.toString()).toList());
  }

  void removeAtIndexFromValues(int index) {
    values.removeAt(index);
    prefs.setStringList('ff_values', _values.map((x) => x.toString()).toList());
  }

  void updateValuesAtIndex(
    int index,
    double Function(double) updateFn,
  ) {
    values[index] = updateFn(_values[index]);
    prefs.setStringList('ff_values', _values.map((x) => x.toString()).toList());
  }

  void insertAtIndexInValues(int index, double value) {
    values.insert(index, value);
    prefs.setStringList('ff_values', _values.map((x) => x.toString()).toList());
  }

  double _selectedPrice = 0.0;
  double get selectedPrice => _selectedPrice;
  set selectedPrice(double value) {
    _selectedPrice = value;
  }

  List<PaymentsStruct> _Payments = [
    PaymentsStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\"Paypal\",\"Img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/k416q1e23aur/250_Paypal_logo-512.webp\"}')),
    PaymentsStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\"Apple pay\",\"Img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/jc02weo4wbmd/app.png\"}')),
    PaymentsStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\"Google pay\",\"Img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/7ino6zpsqulo/Google_Pay_Logo.svg.png\"}')),
    PaymentsStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\"**** 4321\",\"Img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/iumy695u5g7y/mastercard.png\"}')),
    PaymentsStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\"**** 7812\",\"Img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/ewoh7rfum9l6/219_visa.jpg\"}')),
    PaymentsStruct.fromSerializableMap(jsonDecode(
        '{\"Title\":\"Pay at venue\",\"Img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/she-beauty-326kri/assets/9uvkna0yojcf/cash.webp\"}'))
  ];
  List<PaymentsStruct> get Payments => _Payments;
  set Payments(List<PaymentsStruct> value) {
    _Payments = value;
    prefs.setStringList(
        'ff_Payments', value.map((x) => x.serialize()).toList());
  }

  void addToPayments(PaymentsStruct value) {
    Payments.add(value);
    prefs.setStringList(
        'ff_Payments', _Payments.map((x) => x.serialize()).toList());
  }

  void removeFromPayments(PaymentsStruct value) {
    Payments.remove(value);
    prefs.setStringList(
        'ff_Payments', _Payments.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromPayments(int index) {
    Payments.removeAt(index);
    prefs.setStringList(
        'ff_Payments', _Payments.map((x) => x.serialize()).toList());
  }

  void updatePaymentsAtIndex(
    int index,
    PaymentsStruct Function(PaymentsStruct) updateFn,
  ) {
    Payments[index] = updateFn(_Payments[index]);
    prefs.setStringList(
        'ff_Payments', _Payments.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInPayments(int index, PaymentsStruct value) {
    Payments.insert(index, value);
    prefs.setStringList(
        'ff_Payments', _Payments.map((x) => x.serialize()).toList());
  }

  String _selectedPaymentMethod = '';
  String get selectedPaymentMethod => _selectedPaymentMethod;
  set selectedPaymentMethod(String value) {
    _selectedPaymentMethod = value;
  }

  String _selectedPaymentLogo = '';
  String get selectedPaymentLogo => _selectedPaymentLogo;
  set selectedPaymentLogo(String value) {
    _selectedPaymentLogo = value;
  }

  String _selectedStatus = 'Upcoming';
  String get selectedStatus => _selectedStatus;
  set selectedStatus(String value) {
    _selectedStatus = value;
  }

  List<String> _ModalDates = [
    'This week',
    'This month',
    'This year',
    'Maximum'
  ];
  List<String> get ModalDates => _ModalDates;
  set ModalDates(List<String> value) {
    _ModalDates = value;
    prefs.setStringList('ff_ModalDates', value);
  }

  void addToModalDates(String value) {
    ModalDates.add(value);
    prefs.setStringList('ff_ModalDates', _ModalDates);
  }

  void removeFromModalDates(String value) {
    ModalDates.remove(value);
    prefs.setStringList('ff_ModalDates', _ModalDates);
  }

  void removeAtIndexFromModalDates(int index) {
    ModalDates.removeAt(index);
    prefs.setStringList('ff_ModalDates', _ModalDates);
  }

  void updateModalDatesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    ModalDates[index] = updateFn(_ModalDates[index]);
    prefs.setStringList('ff_ModalDates', _ModalDates);
  }

  void insertAtIndexInModalDates(int index, String value) {
    ModalDates.insert(index, value);
    prefs.setStringList('ff_ModalDates', _ModalDates);
  }

  String _selectedModalDate = '';
  String get selectedModalDate => _selectedModalDate;
  set selectedModalDate(String value) {
    _selectedModalDate = value;
  }

  List<DocumentReference> _CART = [];
  List<DocumentReference> get CART => _CART;
  set CART(List<DocumentReference> value) {
    _CART = value;
    prefs.setStringList('ff_CART', value.map((x) => x.path).toList());
  }

  void addToCART(DocumentReference value) {
    CART.add(value);
    prefs.setStringList('ff_CART', _CART.map((x) => x.path).toList());
  }

  void removeFromCART(DocumentReference value) {
    CART.remove(value);
    prefs.setStringList('ff_CART', _CART.map((x) => x.path).toList());
  }

  void removeAtIndexFromCART(int index) {
    CART.removeAt(index);
    prefs.setStringList('ff_CART', _CART.map((x) => x.path).toList());
  }

  void updateCARTAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    CART[index] = updateFn(_CART[index]);
    prefs.setStringList('ff_CART', _CART.map((x) => x.path).toList());
  }

  void insertAtIndexInCART(int index, DocumentReference value) {
    CART.insert(index, value);
    prefs.setStringList('ff_CART', _CART.map((x) => x.path).toList());
  }

  int _selectedRating = 0;
  int get selectedRating => _selectedRating;
  set selectedRating(int value) {
    _selectedRating = value;
  }

  List<int> _ratings = [5, 4, 3, 2, 1];
  List<int> get ratings => _ratings;
  set ratings(List<int> value) {
    _ratings = value;
    prefs.setStringList('ff_ratings', value.map((x) => x.toString()).toList());
  }

  void addToRatings(int value) {
    ratings.add(value);
    prefs.setStringList(
        'ff_ratings', _ratings.map((x) => x.toString()).toList());
  }

  void removeFromRatings(int value) {
    ratings.remove(value);
    prefs.setStringList(
        'ff_ratings', _ratings.map((x) => x.toString()).toList());
  }

  void removeAtIndexFromRatings(int index) {
    ratings.removeAt(index);
    prefs.setStringList(
        'ff_ratings', _ratings.map((x) => x.toString()).toList());
  }

  void updateRatingsAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    ratings[index] = updateFn(_ratings[index]);
    prefs.setStringList(
        'ff_ratings', _ratings.map((x) => x.toString()).toList());
  }

  void insertAtIndexInRatings(int index, int value) {
    ratings.insert(index, value);
    prefs.setStringList(
        'ff_ratings', _ratings.map((x) => x.toString()).toList());
  }

  String _selectedLocation = '';
  String get selectedLocation => _selectedLocation;
  set selectedLocation(String value) {
    _selectedLocation = value;
  }

  List<String> _Sorts = ['Recommended ', 'Popular', 'Top rated', 'Newest'];
  List<String> get Sorts => _Sorts;
  set Sorts(List<String> value) {
    _Sorts = value;
    prefs.setStringList('ff_Sorts', value);
  }

  void addToSorts(String value) {
    Sorts.add(value);
    prefs.setStringList('ff_Sorts', _Sorts);
  }

  void removeFromSorts(String value) {
    Sorts.remove(value);
    prefs.setStringList('ff_Sorts', _Sorts);
  }

  void removeAtIndexFromSorts(int index) {
    Sorts.removeAt(index);
    prefs.setStringList('ff_Sorts', _Sorts);
  }

  void updateSortsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    Sorts[index] = updateFn(_Sorts[index]);
    prefs.setStringList('ff_Sorts', _Sorts);
  }

  void insertAtIndexInSorts(int index, String value) {
    Sorts.insert(index, value);
    prefs.setStringList('ff_Sorts', _Sorts);
  }

  String _selectedSorting = '';
  String get selectedSorting => _selectedSorting;
  set selectedSorting(String value) {
    _selectedSorting = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
