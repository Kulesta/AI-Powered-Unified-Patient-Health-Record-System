import 'package:flutter/material.dart';

import '../core/api/patient_api.dart';
import '../core/l10n/app_localizations.dart';
import '../core/l10n/locale_scope.dart';
import '../core/styles.dart';
import '../core/theme.dart';
import '../core/widgets/api_state.dart';
import '../core/widgets/app_shell.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.api, this.onNavigate});

  final PatientApi api;
  final ValueChanged<int>? onNavigate;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<dynamic>> _data;

  @override
  void initState() {
    super.initState();
    _data = _load();
  }

  Future<List<dynamic>> _load() => Future.wait([
        widget.api.profile(),
        widget.api.upcomingAppointments(),
        widget.api.reminders(),
        widget.api.notifications(),
      ]);

  Future<void> _retry() async {
    final next = _load();
    setState(() => _data = next);
    await next;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return PhoneFrame(
      child: Column(
        children: [
          AppHeader(
            title: t.appTitle,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: t.profile_title,
                  onPressed: () => widget.onNavigate?.call(5),
                  icon: const Icon(Icons.person_outline),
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
            child: FutureBuilder<List<dynamic>>(
              future: _data,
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
                final profile = PatientApi.asMap(snapshot.data![0]);
                final patient = PatientApi.asMap(
                    profile['patient'] ?? profile['profile'] ?? profile);
                final appointments = PatientApi.asList(snapshot.data![1]);
                final reminders = PatientApi.asList(snapshot.data![2]);
                final notifications = PatientApi.asList(snapshot.data![3]);
                final name = PatientApi.field(
                  patient,
                  const ['display_name', 'full_name', 'name'],
                  fallback: [
                    patient['first_name'],
                    patient['last_name'],
                  ]
                      .whereType<String>()
                      .where((part) => part.isNotEmpty)
                      .join(' '),
                );
                return RefreshIndicator(
                  onRefresh: _retry,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      if (name.isNotEmpty) ...[
                        Text(t.home_greeting(name),
                            style: AppText.sectionTitle),
                        Gap.md,
                      ],
                      _quickCard(
                        title: t.home_qrCardTitle,
                        subtitle: t.home_qrCardSubtitle,
                        icon: Icons.qr_code_2,
                        onTap: () => widget.onNavigate?.call(1),
                      ),
                      Gap.lg,
                      _section(
                        title: t.home_nextAppointment,
                        items: appointments.take(1).toList(),
                        emptyText: 'No released appointments are available.',
                        icon: Icons.event_outlined,
                        detailKeys: const [
                          'appointment_date',
                          'scheduled_at',
                          'date',
                          'start_at'
                        ],
                      ),
                      Gap.md,
                      _section(
                        title: t.home_todayMeds,
                        items: reminders,
                        emptyText: 'No medication reminders are available.',
                        icon: Icons.medication_outlined,
                        detailKeys: const [
                          'scheduled_at',
                          'remind_at',
                          'time',
                          'due_at'
                        ],
                      ),
                      Gap.md,
                      _section(
                        title: 'Notifications',
                        items: notifications,
                        emptyText: 'No notifications are available.',
                        icon: Icons.notifications_none,
                        detailKeys: const ['created_at', 'sent_at', 'status'],
                      ),
                      Gap.lg,
                      Row(
                        children: [
                          Expanded(
                            child: _actionTile(
                              icon: Icons.description_outlined,
                              title: t.home_sickLeaveTile,
                              onTap: () => widget.onNavigate?.call(4),
                            ),
                          ),
                          Gap.hMd,
                          Expanded(
                            child: _actionTile(
                              icon: Icons.restaurant_outlined,
                              title: t.home_mealTile,
                              onTap: () => widget.onNavigate?.call(3),
                            ),
                          ),
                        ],
                      ),
                      Gap.lg,
                      Text(
                        t.home_restrictedNote,
                        textAlign: TextAlign.center,
                        style: AppText.caption,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          BottomNav(currentIndex: 0, onTap: (i) => widget.onNavigate?.call(i)),
        ],
      ),
    );
  }

  Widget _section({
    required String title,
    required List<Map<String, dynamic>> items,
    required String emptyText,
    required IconData icon,
    required List<String> detailKeys,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: AppText.sectionTitle),
        Gap.sm,
        if (items.isEmpty)
          AppCard(child: ApiEmptyView(message: emptyText))
        else
          ...items.map((item) {
            final title = PatientApi.field(
              item,
              const [
                'title',
                'name',
                'medication_name',
                'appointment_type',
                'message',
              ],
              fallback: 'Details',
            );
            final detail = PatientApi.field(item, detailKeys);
            final status = PatientApi.field(item, const ['status']);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AppCard(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Icon(icon, color: AppColors.lightPrimary, size: 20),
                    Gap.hSm,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: AppText.label),
                          if (detail.isNotEmpty) ...[
                            Gap.xs,
                            Text(detail, style: AppText.caption),
                          ],
                        ],
                      ),
                    ),
                    if (status.isNotEmpty) StatusPill.neutral(status),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  Widget _quickCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) =>
      InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.lightPrimary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: AppTextStyles.titleMd
                            .copyWith(color: AppColors.lightOnPrimary)),
                    Gap.xs,
                    Text(subtitle, style: AppText.captionOnPrimary),
                  ],
                ),
              ),
              Icon(icon, size: 28, color: AppColors.lightOnPrimary),
            ],
          ),
        ),
      );

  Widget _actionTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) =>
      InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppColors.lightPrimary),
              Gap.sm,
              Text(title, style: AppText.label),
            ],
          ),
        ),
      );
}
