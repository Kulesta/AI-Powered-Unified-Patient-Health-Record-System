import 'package:flutter/material.dart';

import '../core/api/patient_api.dart';
import '../core/l10n/app_localizations.dart';
import '../core/l10n/locale_scope.dart';
import '../core/styles.dart';
import '../core/theme.dart';
import '../core/widgets/api_state.dart';
import '../core/widgets/app_shell.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.api, this.onNavigate});

  final PatientApi api;
  final ValueChanged<int>? onNavigate;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late Future<dynamic> _profile;

  @override
  void initState() {
    super.initState();
    _profile = widget.api.profile();
  }

  void _retry() => setState(() => _profile = widget.api.profile());

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return PhoneFrame(
      child: Column(
        children: [
          AppHeader(
            title: t.profile_title,
            trailing: ValueListenableBuilder<Locale>(
              valueListenable: LocaleScope.of(context),
              builder: (context, locale, _) => LanguageToggle(
                current: locale,
                onChanged: LocaleScope.of(context).setLocale,
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<dynamic>(
              future: _profile,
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
                final result = PatientApi.asMap(snapshot.data);
                final patient = PatientApi.asMap(
                    result['patient'] ?? result['profile'] ?? result);
                final visible = <(String, List<String>)>[
                  ('Name', ['display_name', 'full_name', 'name']),
                  ('Date of birth', ['date_of_birth', 'birth_date']),
                  ('Phone', ['phone_number', 'phone']),
                  ('Preferred language', ['preferred_language']),
                ]
                    .map((field) => (
                          field.$1,
                          PatientApi.field(patient, field.$2),
                        ))
                    .where((field) => field.$2.isNotEmpty)
                    .toList();
                if (visible.isEmpty) {
                  return const ApiEmptyView(
                    message:
                        'No patient profile details are currently available.',
                  );
                }
                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(t.profile_title, style: AppText.cardTitle),
                          Gap.md,
                          ...visible.map((field) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(field.$1, style: AppText.labelMuted),
                                    Gap.xs,
                                    Text(field.$2, style: AppText.body),
                                  ],
                                ),
                              )),
                        ],
                      ),
                    ),
                    Gap.lg,
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: AppSurface.info,
                      child: Text(
                        t.profile_qrNote,
                        style: AppText.caption
                            .copyWith(color: AppColors.onInfoContainer),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          BottomNav(currentIndex: 0, onTap: (i) => widget.onNavigate?.call(i)),
        ],
      ),
    );
  }
}
