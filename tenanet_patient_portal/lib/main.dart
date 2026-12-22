import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/api/api_client.dart';
import 'core/api/patient_api.dart';
import 'core/theme.dart';
import 'core/l10n/locale_controller.dart';
import 'core/l10n/locale_scope.dart';
import 'core/l10n/app_localizations.dart';

import 'screens/sign_in_page.dart';
import 'screens/home_page.dart';
import 'screens/qr_card_page.dart';
import 'screens/appointments_page.dart';
import 'screens/sick_leave_page.dart';
import 'screens/meal_assistant_page.dart';
import 'screens/profile_page.dart';

class _AppFrameworkLocalizationDelegate<T> extends LocalizationsDelegate<T> {
  const _AppFrameworkLocalizationDelegate(this.delegate);

  final LocalizationsDelegate<T> delegate;

  @override
  bool isSupported(Locale locale) => LocaleController.supported.any(
        (supportedLocale) =>
            supportedLocale.languageCode == locale.languageCode,
      );

  @override
  Future<T> load(Locale locale) {
    final frameworkLocale =
        delegate.isSupported(locale) ? locale : const Locale('en');
    return delegate.load(frameworkLocale);
  }

  @override
  bool shouldReload(_AppFrameworkLocalizationDelegate<T> old) =>
      delegate.shouldReload(old.delegate);
}

void main() {
  runApp(const TenaNetApp());
}

class TenaNetApp extends StatefulWidget {
  const TenaNetApp({super.key, this.apiClient});

  final ApiClient? apiClient;

  @override
  State<TenaNetApp> createState() => _TenaNetAppState();
}

class _TenaNetAppState extends State<TenaNetApp> {
  final _localeController = LocaleController();
  late final ApiClient _apiClient = widget.apiClient ??
      ApiClient(
        languageProvider: () => _localeController.value.languageCode,
      );

  @override
  void dispose() {
    _localeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LocaleScope(
      controller: _localeController,
      child: ValueListenableBuilder<Locale>(
        valueListenable: _localeController,
        builder: (context, locale, _) {
          return MaterialApp(
            title: 'TenaNet Patient',
            debugShowCheckedModeBanner: false,
            theme: buildAppTheme(),
            locale: locale,
            supportedLocales: LocaleController.supported,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              _AppFrameworkLocalizationDelegate<MaterialLocalizations>(
                GlobalMaterialLocalizations.delegate,
              ),
              _AppFrameworkLocalizationDelegate<WidgetsLocalizations>(
                GlobalWidgetsLocalizations.delegate,
              ),
              _AppFrameworkLocalizationDelegate<CupertinoLocalizations>(
                GlobalCupertinoLocalizations.delegate,
              ),
            ],
            home: RootShell(apiClient: _apiClient),
          );
        },
      ),
    );
  }
}

/// Holds the signed-in state and the currently selected bottom-nav page.
class RootShell extends StatefulWidget {
  const RootShell({super.key, required this.apiClient});

  final ApiClient apiClient;

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  bool _signedIn = false;
  bool _checkingSession = true;
  String? _sessionError;

  @override
  void initState() {
    super.initState();
    _restoreSession();
  }

  Future<void> _restoreSession() async {
    try {
      if (await widget.apiClient.hasToken) {
        await PatientApi(widget.apiClient).currentPatient();
        if (mounted) setState(() => _signedIn = true);
      }
    } catch (error) {
      _sessionError = error.toString();
      if (error is ApiException && error.statusCode == 401) {
        try {
          await widget.apiClient.clearAccessToken();
        } catch (storageError) {
          _sessionError =
              '${error.toString()} Could not clear the expired session: '
              '$storageError';
        }
      }
    } finally {
      if (mounted) setState(() => _checkingSession = false);
    }
  }

  Future<void> _retrySession() async {
    setState(() {
      _checkingSession = true;
      _sessionError = null;
    });
    await _restoreSession();
  }

  /// Index into [_pages]: 0=Home, 1=Profile, 2=QR, 3=Appointments,
  /// 4=SickLeave, 5=MealAssistant.
  int _index = 0;

  /// Maps the 4-item BottomNav index (0=Home, 1=QR, 2=Meds, 3=Meals)
  /// to the page stack index above.
  void _onNavTap(int navIndex) {
    setState(() {
      switch (navIndex) {
        case 0:
          _index = 0; // Home
          break;
        case 1:
          _index = 2; // QR Card
          break;
        case 2:
          _index = 3; // Appointments / Meds
          break;
        case 3:
          _index = 5; // Meal Assistant
          break;
        case 4:
          _index = 4; // Released patient documents
          break;
        case 5:
          _index = 1; // Profile
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_checkingSession) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (!_signedIn) {
      return SignInPage(
        sessionError: _sessionError,
        onRetrySession: _sessionError == null ? null : _retrySession,
      );
    }

    final pages = [
      HomePage(api: PatientApi(widget.apiClient), onNavigate: _onNavTap),
      ProfilePage(api: PatientApi(widget.apiClient), onNavigate: _onNavTap),
      QrCardPage(api: PatientApi(widget.apiClient), onNavigate: _onNavTap),
      AppointmentsPage(
          api: PatientApi(widget.apiClient), onNavigate: _onNavTap),
      SickLeavePage(api: PatientApi(widget.apiClient), onNavigate: _onNavTap),
      MealAssistantPage(
          api: PatientApi(widget.apiClient), onNavigate: _onNavTap),
    ];

    return IndexedStack(index: _index, children: pages);
  }
}
