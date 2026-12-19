// Maki Dice (Linux)
// github.com/andrewmichaelpowell

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class AppLocalizations {
  final _StringTable _strings;

  const AppLocalizations._(this._strings);

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ar'),
    Locale('bn'),
    Locale('ca'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en', 'AU'),
    Locale('en', 'CA'),
    Locale('en', 'GB'),
    Locale('es'),
    Locale('fi'),
    Locale('fr'),
    Locale('fr', 'CA'),
    Locale('gu'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('kn'),
    Locale('ko'),
    Locale('ml'),
    Locale('mr'),
    Locale('ms'),
    Locale('nb'),
    Locale('nl'),
    Locale('or'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('pt', 'PT'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sl'),
    Locale('sv'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans', countryCode: 'CN'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans', countryCode: 'SG'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant', countryCode: 'TW'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant', countryCode: 'HK'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant', countryCode: 'MO'),
    Locale('zh'),
  ];

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        const AppLocalizations._(_defaultStrings);
  }

  String get calculator => _strings.calculator;
  String get clear => _strings.clear;
  String get delete => _strings.delete;
  String get dice => _strings.dice;
  String get difficulty => _strings.difficulty;
  String get roll => _strings.roll;
  String get successes => _strings.successes;

  static _StringTable _resolve(Locale locale) {
    final lang = locale.languageCode.toLowerCase();
    final script = locale.scriptCode;
    final country = locale.countryCode?.toUpperCase();

    if (lang == 'zh') {
      if (script == 'Hant' ||
          country == 'TW' ||
          country == 'HK' ||
          country == 'MO') {
        return _tables['zh-Hant']!;
      }
      return _tables['zh-Hans']!;
    }

    if (script != null && script.isNotEmpty) {
      final byScript = _tables['$lang-$script'];
      if (byScript != null) return byScript;
    }

    if (country != null && country.isNotEmpty) {
      final byCountry = _tables['$lang-$country'];
      if (byCountry != null) return byCountry;
    }

    return _tables[lang] ?? _defaultStrings;
  }

  static const _StringTable _defaultStrings = _StringTable(
    calculator: 'Calculator',
    clear: 'Clear',
    delete: 'Delete',
    dice: 'Dice',
    difficulty: 'Difficulty',
    roll: 'Roll',
    successes: 'Successes',
  );

  static const Set<String> _supportedLanguageCodes = <String>{
    'ar', 'bn', 'ca', 'cs', 'da', 'de', 'el', 'en', 'es', 'fi', 'fr', 'gu', 'he', 'hi', 'hr', 'hu', 'id', 'it', 'ja', 'kn', 'ko', 'ml', 'mr', 'ms', 'nb', 'nl', 'or', 'pa', 'pl', 'pt', 'ro', 'ru', 'sk', 'sl', 'sv', 'ta', 'te', 'th', 'tr', 'uk', 'ur', 'vi', 'zh',
  };

  static const Map<String, _StringTable> _tables = <String, _StringTable>{
    'en': _defaultStrings,
    'ar': _StringTable(
      calculator: 'الآلة الحاسبة',
      clear: 'مسح',
      delete: 'حذف',
      dice: 'النرد',
      difficulty: 'صعوبة',
      roll: 'ألقِ',
      successes: 'النجاحات',
    ),
    'bn': _StringTable(
      calculator: 'ক্যালকুলেটর',
      clear: 'মুছে ফেলুন',
      delete: 'মুছুন',
      dice: 'পাশা',
      difficulty: 'অসুবিধা',
      roll: 'গড়ানো',
      successes: 'সাফল্য',
    ),
    'ca': _StringTable(
      calculator: 'Calculadora',
      clear: 'Esborra',
      delete: 'Esborra',
      dice: 'Daus',
      difficulty: 'Dificultat',
      roll: 'Tirar',
      successes: 'Èxits',
    ),
    'cs': _StringTable(
      calculator: 'Kalkulačka',
      clear: 'Vymazat',
      delete: 'Smazat',
      dice: 'Kostky',
      difficulty: 'Obtížnost',
      roll: 'Hod',
      successes: 'Úspěchy',
    ),
    'da': _StringTable(
      calculator: 'Lommeregner',
      clear: 'Slette',
      delete: 'Slet',
      dice: 'Terninger',
      difficulty: 'Vanskelighed',
      roll: 'Kast',
      successes: 'Succeser',
    ),
    'de': _StringTable(
      calculator: 'Rechner',
      clear: 'Leeren',
      delete: 'Löschen',
      dice: 'Würfel',
      difficulty: 'Schwierigkeit',
      roll: 'Würfeln',
      successes: 'Erfolge',
    ),
    'el': _StringTable(
      calculator: 'Αριθμομηχανή',
      clear: 'Διαγράφω',
      delete: 'Διαγραφή',
      dice: 'Ζάρια',
      difficulty: 'Δυσκολία',
      roll: 'Ρίξτε',
      successes: 'Επιτυχίες',
    ),
    'en-AU': _StringTable(
      calculator: 'Calculator',
      clear: 'Clear',
      delete: 'Delete',
      dice: 'Dice',
      difficulty: 'Difficulty',
      roll: 'Roll',
      successes: 'Successes',
    ),
    'en-CA': _StringTable(
      calculator: 'Calculator',
      clear: 'Clear',
      delete: 'Delete',
      dice: 'Dice',
      difficulty: 'Difficulty',
      roll: 'Roll',
      successes: 'Successes',
    ),
    'en-GB': _StringTable(
      calculator: 'Calculator',
      clear: 'Clear',
      delete: 'Delete',
      dice: 'Dice',
      difficulty: 'Difficulty',
      roll: 'Roll',
      successes: 'Successes',
    ),
    'es': _StringTable(
      calculator: 'Calculadora',
      clear: 'Borrar',
      delete: 'Borrar',
      dice: 'Dados',
      difficulty: 'Dificultad',
      roll: 'Tirar',
      successes: 'Éxitos',
    ),
    'fi': _StringTable(
      calculator: 'Laskin',
      clear: 'Pyyhi',
      delete: 'Poista',
      dice: 'Noppa',
      difficulty: 'Vaikeusaste',
      roll: 'Heittää',
      successes: 'Onnistumisia',
    ),
    'fr': _StringTable(
      calculator: 'Calculatrice',
      clear: 'Effacer',
      delete: 'Effacer',
      dice: 'Dés',
      difficulty: 'Difficulté',
      roll: 'Lancez',
      successes: 'Succès',
    ),
    'fr-CA': _StringTable(
      calculator: 'Calculatrice',
      clear: 'Effacer',
      delete: 'Effacer',
      dice: 'Dés',
      difficulty: 'Difficulté',
      roll: 'Lancez',
      successes: 'Succès',
    ),
    'gu': _StringTable(
      calculator: 'કેલ્ક્યુલેટર',
      clear: 'કાઢી નાખો',
      delete: 'કાઢી નાખો',
      dice: 'ડાઇસ',
      difficulty: 'મુશ્કેલી',
      roll: 'ફેંકો',
      successes: 'સફળતાઓ',
    ),
    'he': _StringTable(
      calculator: 'מחשבון',
      clear: 'לִמְחוֹק',
      delete: 'מחק',
      dice: 'קוּבִּיוֹת',
      difficulty: 'קוֹשִׁי',
      roll: 'לִזרוֹק',
      successes: 'הַצלָחָה',
    ),
    'hi': _StringTable(
      calculator: 'कैलकुलेटर',
      clear: 'मिटाएं',
      delete: 'हटाएँ',
      dice: 'पासा',
      difficulty: 'कठिनाई',
      roll: 'फैंके',
      successes: 'सफलता',
    ),
    'hr': _StringTable(
      calculator: 'Kalkulator',
      clear: 'Izbriši',
      delete: 'Izbriši',
      dice: 'Kocke',
      difficulty: 'Teškoća',
      roll: 'Baciti',
      successes: 'Uspjesi',
    ),
    'hu': _StringTable(
      calculator: 'Számológép',
      clear: 'Töröl',
      delete: 'Törlés',
      dice: 'Dobókocka',
      difficulty: 'Nehézség',
      roll: 'Dob',
      successes: 'Sikerek',
    ),
    'id': _StringTable(
      calculator: 'Kalkulator',
      clear: 'Menghapus',
      delete: 'Hapus',
      dice: 'Dadu',
      difficulty: 'Kesulitan',
      roll: 'Lempar',
      successes: 'Keberhasilan',
    ),
    'it': _StringTable(
      calculator: 'Calcolatrice',
      clear: 'Cancellare',
      delete: 'Elimina',
      dice: 'Dadi',
      difficulty: 'Difficoltà',
      roll: 'Lanciare',
      successes: 'Successi',
    ),
    'ja': _StringTable(
      calculator: '計算機',
      clear: '消去',
      delete: '削除',
      dice: 'サイコロ',
      difficulty: '困難',
      roll: '振る',
      successes: '成功',
    ),
    'kn': _StringTable(
      calculator: 'ಕ್ಯಾಲ್ಕುಲೇಟರ್',
      clear: 'ಅಳಿಸಿ',
      delete: 'ಅಳಿಸಿ',
      dice: 'ದಾಳ',
      difficulty: 'ಕಷ್ಟದ',
      roll: 'ಉರುಳಿಸಿ',
      successes: 'ಯಶಸ್ಸುಗಳು',
    ),
    'ko': _StringTable(
      calculator: '계산기',
      clear: '지우다',
      delete: '삭제',
      dice: '주사위',
      difficulty: '어려움',
      roll: '를 굴리세요',
      successes: '성공',
    ),
    'ml': _StringTable(
      calculator: 'കാൽക്കുലേറ്റർ',
      clear: 'മായ്ക്കുക',
      delete: 'ഇല്ലാതാക്കുക',
      dice: 'ഡൈസ്',
      difficulty: 'ബുദ്ധിമുട്ട്',
      roll: 'ഉരുട്ടുക',
      successes: 'വിജയങ്ങൾ',
    ),
    'mr': _StringTable(
      calculator: 'कॅल्क्युलेटर',
      clear: 'पुसून',
      delete: 'हटवा',
      dice: 'फासे',
      difficulty: 'अडचण',
      roll: 'टाका',
      successes: 'यश',
    ),
    'ms': _StringTable(
      calculator: 'Kalkulator',
      clear: 'Padam',
      delete: 'Padam',
      dice: 'Dadu',
      difficulty: 'Kesukaran',
      roll: 'Gulung',
      successes: 'Kejayaan',
    ),
    'nb': _StringTable(
      calculator: 'Kalkulator',
      clear: 'Viske',
      delete: 'Slett',
      dice: 'Terning',
      difficulty: 'Vanskelighet',
      roll: 'Kast',
      successes: 'Suksesser',
    ),
    'nl': _StringTable(
      calculator: 'Rekenmachine',
      clear: 'Wis',
      delete: 'Wis',
      dice: 'Dobbelstenen',
      difficulty: 'Moeilijkheid',
      roll: 'Gooi',
      successes: 'Successen',
    ),
    'or': _StringTable(
      calculator: 'କାଲକୁଲେଟର',
      clear: 'ସଫା',
      delete: 'ଡିଲିଟ୍ କରନ୍ତୁ',
      dice: 'ପାସା',
      difficulty: 'କଠିନତା',
      roll: 'ଗଡ଼ାଇବା',
      successes: 'ସଫଳତାଗୁଡ଼ିକ',
    ),
    'pa': _StringTable(
      calculator: 'ਕੈਲਕੁਲੇਟਰ',
      clear: 'ਮਿਟਾਓ',
      delete: 'ਮਿਟਾਓ',
      dice: 'ਪਾਸਾ',
      difficulty: 'ਮੁਸ਼ਕਲ',
      roll: 'ਘੁਮਾਓ',
      successes: 'ਸਫਲਤਾਵਾਂ',
    ),
    'pl': _StringTable(
      calculator: 'Kalkulator',
      clear: 'Usuwać',
      delete: 'Usuń',
      dice: 'Kostka do Gry',
      difficulty: 'Trudność',
      roll: 'Rzuć',
      successes: 'Sukcesy',
    ),
    'pt': _StringTable(
      calculator: 'Calculadora',
      clear: 'Apagar',
      delete: 'Apagar',
      dice: 'Dados',
      difficulty: 'Dificuldade',
      roll: 'Lançar',
      successes: 'Sucessos',
    ),
    'pt-BR': _StringTable(
      calculator: 'Calculadora',
      clear: 'Apagar',
      delete: 'Apagar',
      dice: 'Dados',
      difficulty: 'Dificuldade',
      roll: 'Lançar',
      successes: 'Sucessos',
    ),
    'pt-PT': _StringTable(
      calculator: 'Calculadora',
      clear: 'Apagar',
      delete: 'Apagar',
      dice: 'Dados',
      difficulty: 'Dificuldade',
      roll: 'Lançar',
      successes: 'Sucessos',
    ),
    'ro': _StringTable(
      calculator: 'Calculator',
      clear: 'Şterge',
      delete: 'Șterge',
      dice: 'Zaruri',
      difficulty: 'Dificultate',
      roll: 'Aruncă',
      successes: 'Succese',
    ),
    'ru': _StringTable(
      calculator: 'Калькулятор',
      clear: 'Стереть',
      delete: 'Удалить',
      dice: 'Кубики',
      difficulty: 'Сложность',
      roll: 'Бросьте',
      successes: 'Успехи',
    ),
    'sk': _StringTable(
      calculator: 'Kalkulačka',
      clear: 'Vymazať',
      delete: 'Vymazať',
      dice: 'Kocky',
      difficulty: 'Náročnosť',
      roll: 'Hoď',
      successes: 'Úspechy',
    ),
    'sl': _StringTable(
      calculator: 'Kalkulator',
      clear: 'Izbriši',
      delete: 'Izbriši',
      dice: 'Kocke',
      difficulty: 'Težavnost',
      roll: 'Vrzi',
      successes: 'Uspehi',
    ),
    'sv': _StringTable(
      calculator: 'Kalkylator',
      clear: 'Radera',
      delete: 'Radera',
      dice: 'Tärningar',
      difficulty: 'Svårighet',
      roll: 'Slå',
      successes: 'Framgångar',
    ),
    'ta': _StringTable(
      calculator: 'கால்குலேட்டர்',
      clear: 'அழி',
      delete: 'நீக்கு',
      dice: 'பகடை',
      difficulty: 'சிரமம்',
      roll: 'உருட்டு',
      successes: 'வெற்றிகள்',
    ),
    'te': _StringTable(
      calculator: 'కాలిక్యులేటర్',
      clear: 'చెరిపివేయండి',
      delete: 'తొలగించు',
      dice: 'పాచికలు',
      difficulty: 'కష్టం',
      roll: 'వేయండి',
      successes: 'విజయాలు',
    ),
    'th': _StringTable(
      calculator: 'เครื่องคิดเลข',
      clear: 'ลบ',
      delete: 'ลบ',
      dice: 'ลูกเต๋า',
      difficulty: 'ความยากลำบาก',
      roll: 'ทอย',
      successes: 'ความสำเร็จ',
    ),
    'tr': _StringTable(
      calculator: 'Hesap Makinesi',
      clear: 'Silmek',
      delete: 'Sil',
      dice: 'Zarlar',
      difficulty: 'Zorluk',
      roll: 'Atmak',
      successes: 'Başarı',
    ),
    'uk': _StringTable(
      calculator: 'Калькулятор',
      clear: 'Стерти',
      delete: 'Видалити',
      dice: 'Кубики',
      difficulty: 'Складність',
      roll: 'Киньте',
      successes: 'Успіхи',
    ),
    'ur': _StringTable(
      calculator: 'کیلکولیٹر',
      clear: 'مٹانا',
      delete: 'حذف کریں',
      dice: 'ڈائس',
      difficulty: 'مشکل',
      roll: 'رول',
      successes: 'کامیابیاں',
    ),
    'vi': _StringTable(
      calculator: 'Máy tính',
      clear: 'Xóa',
      delete: 'Xóa',
      dice: 'Xúc Xắc',
      difficulty: 'Khó Khăn',
      roll: 'Tung',
      successes: 'Thành Công',
    ),
    'zh-Hans': _StringTable(
      calculator: '计算器',
      clear: '擦除',
      delete: '删除',
      dice: '骰子',
      difficulty: '困难',
      roll: '掷',
      successes: '成功',
    ),
    'zh-Hant': _StringTable(
      calculator: '計算機',
      clear: '擦除',
      delete: '刪除',
      dice: '骰子',
      difficulty: '困難',
      roll: '擲',
      successes: '成功',
    ),
  };
}

class _StringTable {
  final String calculator;
  final String clear;
  final String delete;
  final String dice;
  final String difficulty;
  final String roll;
  final String successes;

  const _StringTable({
    required this.calculator,
    required this.clear,
    required this.delete,
    required this.dice,
    required this.difficulty,
    required this.roll,
    required this.successes,
  });
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations._supportedLanguageCodes
          .contains(locale.languageCode.toLowerCase());

  @override
  Future<AppLocalizations> load(Locale locale) =>
      SynchronousFuture<AppLocalizations>(
        AppLocalizations._(AppLocalizations._resolve(locale)),
      );

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
