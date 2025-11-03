import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_name': 'BrainBuddy',
      'welcome': 'Welcome to BrainBuddy!',
      'start_learning': 'Start Learning',
      'english': 'English',
      'math': 'Math',
      'level': 'Level',
      'stars': 'Stars',
      'continue': 'Continue',
      'start': 'Start',
      'next': 'Next',
      'submit': 'Submit',
      'correct': 'Correct!',
      'incorrect': 'Try again!',
      'lesson_complete': 'Lesson Complete!',
      'you_earned': 'You earned',
      'stars_earned': 'stars!',
      'try_again': 'Try Again',
      'home': 'Home',
      'profile': 'Profile',
      'achievements': 'Achievements',
      'progress': 'Progress',
      'settings': 'Settings',
      'language': 'Language',
      'total_stars': 'Total Stars',
      'lessons_completed': 'Lessons Completed',
      'current_level': 'Current Level',
      'select_subject': 'Select a Subject',
      'locked': 'Locked',
      'unlocked': 'Unlocked',
      'complete_previous': 'Complete previous level to unlock',
    },
    'id': { // Bahasa Indonesia
      'app_name': 'BrainBuddy',
      'welcome': 'Selamat datang di BrainBuddy!',
      'start_learning': 'Mulai Belajar',
      'english': 'Bahasa Inggris',
      'math': 'Matematika',
      'level': 'Tingkat',
      'stars': 'Bintang',
      'continue': 'Lanjutkan',
      'start': 'Mulai',
      'next': 'Berikutnya',
      'submit': 'Kirim',
      'correct': 'Benar!',
      'incorrect': 'Coba lagi!',
      'lesson_complete': 'Pelajaran Selesai!',
      'you_earned': 'Kamu mendapat',
      'stars_earned': 'bintang!',
      'try_again': 'Coba Lagi',
      'home': 'Beranda',
      'profile': 'Profil',
      'achievements': 'Pencapaian',
      'progress': 'Kemajuan',
      'settings': 'Pengaturan',
      'language': 'Bahasa',
      'total_stars': 'Total Bintang',
      'lessons_completed': 'Pelajaran Selesai',
      'current_level': 'Tingkat Saat Ini',
      'select_subject': 'Pilih Mata Pelajaran',
      'locked': 'Terkunci',
      'unlocked': 'Terbuka',
      'complete_previous': 'Selesaikan tingkat sebelumnya untuk membuka',
    },
    'th': { // Thai
      'app_name': 'BrainBuddy',
      'welcome': 'ยินดีต้อนรับสู่ BrainBuddy!',
      'start_learning': 'เริ่มเรียนรู้',
      'english': 'ภาษาอังกฤษ',
      'math': 'คณิตศาสตร์',
      'level': 'ระดับ',
      'stars': 'ดาว',
      'continue': 'ดำเนินการต่อ',
      'start': 'เริ่ม',
      'next': 'ถัดไป',
      'submit': 'ส่ง',
      'correct': 'ถูกต้อง!',
      'incorrect': 'ลองใหม่อีกครั้ง!',
      'lesson_complete': 'บทเรียนเสร็จสิ้น!',
      'you_earned': 'คุณได้รับ',
      'stars_earned': 'ดาว!',
      'try_again': 'ลองอีกครั้ง',
      'home': 'หน้าแรก',
      'profile': 'โปรไฟล์',
      'achievements': 'ความสำเร็จ',
      'progress': 'ความคืบหน้า',
      'settings': 'การตั้งค่า',
      'language': 'ภาษา',
      'total_stars': 'ดาวทั้งหมด',
      'lessons_completed': 'บทเรียนที่เสร็จสิ้น',
      'current_level': 'ระดับปัจจุบัน',
      'select_subject': 'เลือกวิชา',
      'locked': 'ล็อค',
      'unlocked': 'ปลดล็อค',
      'complete_previous': 'ทำระดับก่อนหน้าให้เสร็จเพื่อปลดล็อค',
    },
    'tl': { // Tagalog
      'app_name': 'BrainBuddy',
      'welcome': 'Maligayang pagdating sa BrainBuddy!',
      'start_learning': 'Magsimulang Matuto',
      'english': 'Ingles',
      'math': 'Matematika',
      'level': 'Antas',
      'stars': 'Bituin',
      'continue': 'Magpatuloy',
      'start': 'Simulan',
      'next': 'Susunod',
      'submit': 'Isumite',
      'correct': 'Tama!',
      'incorrect': 'Subukan muli!',
      'lesson_complete': 'Tapos na ang Aralin!',
      'you_earned': 'Nakakuha ka ng',
      'stars_earned': 'bituin!',
      'try_again': 'Subukan Muli',
      'home': 'Tahanan',
      'profile': 'Profile',
      'achievements': 'Mga Tagumpay',
      'progress': 'Pag-unlad',
      'settings': 'Mga Setting',
      'language': 'Wika',
      'total_stars': 'Kabuuang Bituin',
      'lessons_completed': 'Natapos na Aralin',
      'current_level': 'Kasalukuyang Antas',
      'select_subject': 'Pumili ng Paksa',
      'locked': 'Nakakandado',
      'unlocked': 'Bukas',
      'complete_previous': 'Tapusin ang nakaraang antas upang buksan',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }

  String get appName => translate('app_name');
  String get welcome => translate('welcome');
  String get startLearning => translate('start_learning');
  String get english => translate('english');
  String get math => translate('math');
  String get level => translate('level');
  String get stars => translate('stars');
  String get continueButton => translate('continue');
  String get start => translate('start');
  String get next => translate('next');
  String get submit => translate('submit');
  String get correct => translate('correct');
  String get incorrect => translate('incorrect');
  String get lessonComplete => translate('lesson_complete');
  String get youEarned => translate('you_earned');
  String get starsEarned => translate('stars_earned');
  String get tryAgain => translate('try_again');
  String get home => translate('home');
  String get profile => translate('profile');
  String get achievements => translate('achievements');
  String get progress => translate('progress');
  String get settings => translate('settings');
  String get language => translate('language');
  String get totalStars => translate('total_stars');
  String get lessonsCompleted => translate('lessons_completed');
  String get currentLevel => translate('current_level');
  String get selectSubject => translate('select_subject');
  String get locked => translate('locked');
  String get unlocked => translate('unlocked');
  String get completePrevious => translate('complete_previous');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'id', 'th', 'tl'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

