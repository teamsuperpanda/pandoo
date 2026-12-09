import 'dart:ui';

/// One row in the settings language picker.
class LanguageOption {
  const LanguageOption({
    required this.tag,
    required this.locale,
    required this.displayName,
    this.englishName,
  });

  /// BCP-47 tag, used as the dropdown value and stored in settings.
  final String tag;

  /// The locale this option selects, or null for "follow the system".
  final Locale? locale;

  /// The language's own name, for example `Deutsch`.
  final String displayName;

  /// The English name, for example `German`, so an English speaker can search
  /// for what they see in their own UI.
  final String? englishName;
}

/// Builds the language picker from the locales the app actually ships.
///
/// Taking the option set from `AppLocalizations.supportedLocales` is what keeps
/// this list honest: a translation cannot be added without appearing in
/// settings, and the picker can never offer a locale the app cannot render.
/// The names come from [_localeNames] because Flutter and `intl` expose no
/// endonym lookup; an unknown locale falls back to its own tag.
List<LanguageOption> languageOptionsFor(Iterable<Locale> supportedLocales) {
  return [for (final locale in supportedLocales) _optionFor(locale)];
}

LanguageOption _optionFor(Locale locale) {
  final tag = tagFromLocale(locale);
  return LanguageOption(
    tag: tag,
    locale: locale,
    displayName: _localeNames[tag] ?? tag,
    englishName: _englishNames[tag],
  );
}

const Map<String, String> _accentFolds = {
  'á': 'a',
  'à': 'a',
  'â': 'a',
  'ä': 'a',
  'ã': 'a',
  'å': 'a',
  'ā': 'a',
  'ç': 'c',
  'ć': 'c',
  'č': 'c',
  'ď': 'd',
  'é': 'e',
  'è': 'e',
  'ê': 'e',
  'ë': 'e',
  'ě': 'e',
  'ę': 'e',
  'ğ': 'g',
  'í': 'i',
  'ì': 'i',
  'î': 'i',
  'ï': 'i',
  'ī': 'i',
  'ł': 'l',
  'ñ': 'n',
  'ń': 'n',
  'ň': 'n',
  'ó': 'o',
  'ò': 'o',
  'ô': 'o',
  'ö': 'o',
  'õ': 'o',
  'ø': 'o',
  'ř': 'r',
  'ś': 's',
  'š': 's',
  'ş': 's',
  'ť': 't',
  'ú': 'u',
  'ù': 'u',
  'û': 'u',
  'ü': 'u',
  'ů': 'u',
  'ū': 'u',
  'ý': 'y',
  'ÿ': 'y',
  'ž': 'z',
  'ź': 'z',
  'ż': 'z',
  'ß': 'ss',
};

/// Lowercases and strips Latin accents so the language search finds `Español`
/// when the user types `Espanol`.
String foldLanguageName(String value) {
  final buffer = StringBuffer();
  for (final rune in value.toLowerCase().runes) {
    final char = String.fromCharCode(rune);
    buffer.write(_accentFolds[char] ?? char);
  }
  return buffer.toString();
}

/// Native display names keyed by BCP-47 tag. This table is names only: the
/// options themselves come from `supportedLocales`.
const Map<String, String> _localeNames = {
  'af': 'Afrikaans',
  'am': 'አማርኛ',
  'ar': 'العربية',
  'az': 'Azərbaycan',
  'be': 'Беларуская',
  'bg': 'Български',
  'bn': 'বাংলা',
  'ca': 'Català',
  'cs': 'Čeština',
  'da': 'Dansk',
  'de': 'Deutsch',
  'el': 'Ελληνικά',
  'en': 'English',
  'en-AU': 'English (Australia)',
  'en-CA': 'English (Canada)',
  'en-GB': 'English (United Kingdom)',
  'en-IN': 'English (India)',
  'en-SG': 'English (Singapore)',
  'en-ZA': 'English (South Africa)',
  'es': 'Español',
  'es-419': 'Español (Latinoamérica)',
  'et': 'Eesti',
  'eu': 'Euskara',
  'fa': 'فارسی',
  'fi': 'Suomi',
  'fil': 'Filipino',
  'fr': 'Français',
  'fr-CA': 'Français (Canada)',
  'fr-FR': 'Français (France)',
  'gl': 'Galego',
  'gu': 'ગુજરાતી',
  'he': 'עברית',
  'hi': 'हिन्दी',
  'hr': 'Hrvatski',
  'hu': 'Magyar',
  'hy': 'Հայերեն',
  'id': 'Indonesia',
  'it': 'Italiano',
  'ja': '日本語',
  'ka': 'ქართული',
  'kk': 'Қазақ',
  'kn': 'ಕನ್ನಡ',
  'ko': '한국어',
  'lt': 'Lietuvių',
  'lv': 'Latviešu',
  'mk': 'Македонски',
  'ml': 'മലയാളം',
  'mn': 'Монгол',
  'mr': 'मराठी',
  'ms': 'Bahasa Melayu',
  'my': 'မြန်မာဘာသာ',
  'nb': 'Norsk Bokmål',
  'nl': 'Nederlands',
  'pl': 'Polski',
  'pt': 'Português',
  'pt-BR': 'Português (Brasil)',
  'pt-PT': 'Português (Portugal)',
  'ro': 'Română',
  'ru': 'Русский',
  'sk': 'Slovenčina',
  'sl': 'Slovenščina',
  'sq': 'Shqip',
  'sr': 'Српски',
  'sv': 'Svenska',
  'ta': 'தமிழ்',
  'te': 'తెలుగు',
  'th': 'ไทย',
  'tr': 'Türkçe',
  'uk': 'Українська',
  'ur': 'اردو',
  'vi': 'Tiếng Việt',
  'zh': '中文',
  'zh-CN': '中文 (简体, 中国)',
  'zh-HK': '中文 (繁體, 香港)',
  'zh-TW': '中文 (繁體, 台灣)',
};

/// English names keyed by BCP-47 tag, so an English UI user can search for
/// `German` instead of typing `Deutsch`.
const Map<String, String> _englishNames = {
  'af': 'Afrikaans',
  'am': 'Amharic',
  'ar': 'Arabic',
  'az': 'Azerbaijani',
  'be': 'Belarusian',
  'bg': 'Bulgarian',
  'bn': 'Bengali',
  'ca': 'Catalan',
  'cs': 'Czech',
  'da': 'Danish',
  'de': 'German',
  'el': 'Greek',
  'en': 'English',
  'en-AU': 'English (Australia)',
  'en-CA': 'English (Canada)',
  'en-GB': 'English (United Kingdom)',
  'en-IN': 'English (India)',
  'en-SG': 'English (Singapore)',
  'en-ZA': 'English (South Africa)',
  'es': 'Spanish',
  'es-419': 'Spanish (Latin America)',
  'et': 'Estonian',
  'eu': 'Basque',
  'fa': 'Persian',
  'fi': 'Finnish',
  'fil': 'Filipino',
  'fr': 'French',
  'fr-CA': 'French (Canada)',
  'fr-FR': 'French (France)',
  'gl': 'Galician',
  'gu': 'Gujarati',
  'he': 'Hebrew',
  'hi': 'Hindi',
  'hr': 'Croatian',
  'hu': 'Hungarian',
  'hy': 'Armenian',
  'id': 'Indonesian',
  'it': 'Italian',
  'ja': 'Japanese',
  'ka': 'Georgian',
  'kk': 'Kazakh',
  'kn': 'Kannada',
  'ko': 'Korean',
  'lt': 'Lithuanian',
  'lv': 'Latvian',
  'mk': 'Macedonian',
  'ml': 'Malayalam',
  'mn': 'Mongolian',
  'mr': 'Marathi',
  'ms': 'Malay',
  'my': 'Burmese',
  'nb': 'Norwegian Bokmal',
  'nl': 'Dutch',
  'pl': 'Polish',
  'pt': 'Portuguese',
  'pt-BR': 'Portuguese (Brazil)',
  'pt-PT': 'Portuguese (Portugal)',
  'ro': 'Romanian',
  'ru': 'Russian',
  'sk': 'Slovak',
  'sl': 'Slovenian',
  'sq': 'Albanian',
  'sr': 'Serbian',
  'sv': 'Swedish',
  'ta': 'Tamil',
  'te': 'Telugu',
  'th': 'Thai',
  'tr': 'Turkish',
  'uk': 'Ukrainian',
  'ur': 'Urdu',
  'vi': 'Vietnamese',
  'zh': 'Chinese',
  'zh-CN': 'Chinese (Simplified)',
  'zh-HK': 'Chinese (Traditional, Hong Kong)',
  'zh-TW': 'Chinese (Traditional, Taiwan)',
};

/// Parses a settings tag such as `pt-BR` into a [Locale].
Locale localeFromTag(String tag) {
  final parts = tag.split('-');
  if (parts.length == 1) return Locale(parts.first);
  return Locale.fromSubtags(languageCode: parts.first, countryCode: parts[1]);
}

/// Formats a [Locale] as a settings tag, matching [LanguageOption.tag].
String tagFromLocale(Locale locale) {
  final country = locale.countryCode;
  return country == null || country.isEmpty
      ? locale.languageCode
      : '${locale.languageCode}-$country';
}
