import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../core/api/patient_api.dart';
import '../core/l10n/app_localizations.dart';
import '../core/l10n/locale_scope.dart';
import '../core/styles.dart';
import '../core/theme.dart';
import '../core/widgets/api_state.dart';
import '../core/widgets/app_shell.dart';

class QrCardPage extends StatefulWidget {
  const QrCardPage({super.key, required this.api, this.onNavigate});

  final PatientApi api;
  final ValueChanged<int>? onNavigate;

  @override
  State<QrCardPage> createState() => _QrCardPageState();
}

class _QrCardPageState extends State<QrCardPage> {
  late Future<dynamic> _card;
  bool _refreshing = false;

  @override
  void initState() {
    super.initState();
    _card = widget.api.patientCard();
  }

  Future<void> _refresh() async {
    setState(() {
      _refreshing = true;
      _card = _refreshAndLoad();
    });
    try {
      await _card;
    } finally {
      if (mounted) setState(() => _refreshing = false);
    }
  }

  Future<dynamic> _refreshAndLoad() async {
    await widget.api.refreshPatientCard();
    return widget.api.patientCard();
  }

  void _retry() => setState(() => _card = widget.api.patientCard());

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return PhoneFrame(
      child: Column(
        children: [
          AppHeader(
            title: t.qr_title,
            showBack: true,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Refresh patient card',
                  onPressed: _refreshing ? null : _refresh,
                  icon: _refreshing
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.refresh),
                ),
                ValueListenableBuilder<Locale>(
                  valueListenable: LocaleScope.of(context),
                  builder: (context, locale, _) => LanguageToggle(
                    current: locale,
                    onChanged: LocaleScope.of(context).setLocale,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<dynamic>(
              future: _card,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const ApiLoading();
                }
                if (snapshot.hasError) {
                  return ApiErrorView(
                    message: snapshot.error.toString(),
                    onRetry: _retry,
                  );
                }
                final token = _opaqueToken(snapshot.data);
                if (token == null) {
                  return ApiErrorView(
                    message: 'The patient-card response did not include an '
                        'opaque_token. A QR code was not generated.',
                    onRetry: _retry,
                  );
                }
                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    AppCard(
                      padding: const EdgeInsets.all(20),
                      radius: 16,
                      child: Column(
                        children: [
                          Text(t.qr_title, style: AppText.cardTitleLg),
                          Gap.lg,
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.lightSurfaceContainerLow,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: AppColors.lightOutlineVariant),
                            ),
                            child: QrImageView(
                              data: token,
                              size: 210,
                              backgroundColor: Colors.white,
                              errorCorrectionLevel: QrErrorCorrectLevel.H,
                            ),
                          ),
                          Gap.md,
                          const Text(
                            'This QR contains only a protected opaque lookup '
                            'value. It does not grant access to medical records.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    Gap.lg,
                    AppBanner.info(
                      icon: Icons.shield_outlined,
                      leadIn: t.qr_identificationLead,
                      message: t.qr_identificationBody,
                    ),
                  ],
                );
              },
            ),
          ),
          BottomNav(currentIndex: 1, onTap: (i) => widget.onNavigate?.call(i)),
        ],
      ),
    );
  }

  String? _opaqueToken(dynamic value) {
    var data = value;
    for (var depth = 0; depth < 3; depth++) {
      final map = PatientApi.asMap(data);
      final token = map['opaque_token'];
      if (token is String && token.isNotEmpty) return token;
      data = map['card'] ?? map['qr'];
      if (data == null) return null;
    }
    return null;
  }
}
