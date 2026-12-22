import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds and persists the active [Locale] for the app.
class LocaleController extends ValueNotifier<Locale> {
  LocaleController() : super(const Locale('en')) {
    _load();
  }

  bool _hasUserSelectedLocale = false;

  /// Locales the app ships with. Order here is the order shown in the
  /// language dropdown (after the currently selected one).
  static const supported = <Locale>[
    Locale('en'),
    Locale('am'),
    Locale('ti'),
    Locale('om'),
  ];

  /// Human-readable label for the language switcher.
  static String labelFor(Locale locale) {
    switch (locale.languageCode) {
      case 'am':
        return 'አማ';
      case 'ti':
        return 'ትግ';
      case 'om':
        return 'OM';
      case 'en':
      default:
        return 'EN';
    }
  }

  /// Full name (used in settings screens / semantics).
  static String nameFor(Locale locale) {
    switch (locale.languageCode) {
      case 'am':
        return 'አማርኛ';
      case 'ti':
        return 'ትግርኛ';
      case 'om':
        return 'Afaan Oromoo';
      case 'en':
      default:
        return 'English';
    }
  }

  /// Change the active locale and notify listeners.
  void setLocale(Locale locale) {
    if (!supported.contains(locale)) return;
    _hasUserSelectedLocale = true;
    if (value == locale) return;
    value = locale;
    _save(locale);
  }

  // ---------------------------------------------------------------------------
  // Persistence
  // ---------------------------------------------------------------------------

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString('locale');
    if (!_hasUserSelectedLocale && code != null) {
      final loaded = Locale(code);
      if (supported.contains(loaded)) value = loaded;
    }
  }

  Future<void> _save(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', locale.languageCode);
  }

  @override
  void dispose() {
    // no resources to release yet
    super.dispose();
  }
}
