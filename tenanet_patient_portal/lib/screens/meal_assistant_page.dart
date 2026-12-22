import 'package:flutter/material.dart';

import '../core/api/patient_api.dart';
import '../core/l10n/app_localizations.dart';
import '../core/l10n/locale_scope.dart';
import '../core/styles.dart';
import '../core/theme.dart';
import '../core/widgets/api_state.dart';
import '../core/widgets/app_shell.dart';

class MealAssistantPage extends StatefulWidget {
  const MealAssistantPage({super.key, required this.api, this.onNavigate});

  final PatientApi api;
  final ValueChanged<int>? onNavigate;

  @override
  State<MealAssistantPage> createState() => _MealAssistantPageState();
}

class _MealAssistantPageState extends State<MealAssistantPage> {
  final _queryController = TextEditingController();
  bool _loading = false;
  String? _error;
  Map<String, dynamic>? _result;

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  Future<void> _ask(String language) async {
    final question = _queryController.text.trim();
    if (question.isEmpty) {
      setState(() {
        _error = 'Enter a question before requesting meal suggestions.';
        _result = null;
      });
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
      _result = null;
    });
    try {
      final result = await widget.api.askMeal(
        question: question,
        language: language,
      );
      if (mounted) setState(() => _result = result);
    } catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final language = LocaleScope.of(context).value.languageCode;
    return PhoneFrame(
      child: Column(
        children: [
          AppHeader(
            title: t.meal_title,
            subtitle: t.meal_subtitle,
            trailing: ValueListenableBuilder<Locale>(
              valueListenable: LocaleScope.of(context),
              builder: (context, locale, _) => LanguageToggle(
                current: locale,
                onChanged: LocaleScope.of(context).setLocale,
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: AppSurface.info,
                  child: Text(
                    'Medication context is retrieved by the patient '
                    'meal-assistant service. This app does not load or send '
                    'professional patient-record data.',
                    style: AppTextStyles.labelSm
                        .copyWith(color: AppColors.onInfoContainer),
                  ),
                ),
                Gap.md,
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: AppSurface.card,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextField(
                        controller: _queryController,
                        minLines: 2,
                        maxLines: 4,
                        enabled: !_loading,
                        style: AppText.body,
                        decoration: InputDecoration(
                          hintText: t.meal_query,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      Gap.sm,
                      ElevatedButton(
                        onPressed: _loading ? null : () => _ask(language),
                        child: _loading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(t.meal_ask),
                      ),
                    ],
                  ),
                ),
                if (_loading) ...[
                  Gap.md,
                  const ApiLoading(),
                ],
                if (_error != null) ...[
                  Gap.md,
                  ApiErrorView(message: _error!),
                ],
                if (_result != null) ...[
                  Gap.md,
                  _suggestions(_result!),
                ],
                Gap.md,
                _disclaimer(t),
              ],
            ),
          ),
          BottomNav(currentIndex: 3, onTap: (i) => widget.onNavigate?.call(i)),
        ],
      ),
    );
  }

  Widget _suggestions(Map<String, dynamic> result) {
    final t = AppLocalizations.of(context);
    final suggestions = PatientApi.asList(result['suggestions']);
    final evidence = PatientApi.asList(result['evidence']);
    final limitations = result['limitations'] is List
        ? (result['limitations'] as List)
            .map((item) => item.toString())
            .toList()
        : <String>[];
    final disclaimer = result['safety_disclaimer']?.toString();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (suggestions.isEmpty)
          const AppCard(
            child: ApiEmptyView(
              message:
                  'The service completed without returning meal suggestions.',
            ),
          )
        else
          ...suggestions.map((suggestion) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        PatientApi.field(suggestion, const ['title'],
                            fallback: 'Suggestion'),
                        style: AppText.cardTitle,
                      ),
                      Gap.sm,
                      Text(
                        PatientApi.field(suggestion, const ['explanation']),
                        style: AppText.body,
                      ),
                      ...PatientApi.asList(suggestion['evidence']).map(
                        (source) => Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            '${PatientApi.field(source, const [
                                  'source_title'
                                ], fallback: 'Evidence')}'
                            '${PatientApi.field(source, const [
                                  'review_date'
                                ]).isEmpty ? '' : ' · ${PatientApi.field(source, const [
                                    'review_date'
                                  ])}'}',
                            style: AppText.caption,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )),
        if (evidence.isNotEmpty) ...[
          Gap.sm,
          Text(t.meal_evidenceCited, style: AppText.labelPrimary),
          ...evidence.map((source) => Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  '${PatientApi.field(source, const [
                        'source_title',
                        'title'
                      ], fallback: 'Evidence')}'
                  '${PatientApi.field(source, const [
                        'review_date'
                      ]).isEmpty ? '' : ' · ${PatientApi.field(source, const [
                          'review_date'
                        ])}'}',
                  style: AppText.caption,
                ),
              )),
        ],
        if (limitations.isNotEmpty) ...[
          Gap.md,
          AppBanner.warning(
            icon: Icons.info_outline,
            leadIn: 'Limitations',
            message: limitations.join(' '),
          ),
        ],
        if (disclaimer != null && disclaimer.isNotEmpty) ...[
          Gap.md,
          Text(disclaimer, style: AppText.caption),
        ],
      ],
    );
  }

  Widget _disclaimer(AppLocalizations t) => Container(
        padding: const EdgeInsets.all(12),
        decoration: AppSurface.neutral,
        child: RichText(
          text: TextSpan(
            style: AppText.caption,
            children: [
              TextSpan(
                text: '${t.meal_disclaimerLead}: ',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              TextSpan(text: t.meal_disclaimerBody),
            ],
          ),
        ),
      );
}
