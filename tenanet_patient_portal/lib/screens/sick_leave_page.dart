import 'package:flutter/material.dart';

import '../core/api/patient_api.dart';
import '../core/l10n/app_localizations.dart';
import '../core/styles.dart';
import '../core/widgets/api_state.dart';
import '../core/widgets/app_shell.dart';

class SickLeavePage extends StatefulWidget {
  const SickLeavePage({super.key, required this.api, this.onNavigate});

  final PatientApi api;
  final ValueChanged<int>? onNavigate;

  @override
  State<SickLeavePage> createState() => _SickLeavePageState();
}

class _SickLeavePageState extends State<SickLeavePage> {
  late Future<dynamic> _documents;

  @override
  void initState() {
    super.initState();
    _documents = widget.api.releasedDocuments();
  }

  void _retry() => setState(() => _documents = widget.api.releasedDocuments());

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return PhoneFrame(
      child: Column(
        children: [
          AppHeader(title: t.sickLeave_title, showBack: true),
          Expanded(
            child: FutureBuilder<dynamic>(
              future: _documents,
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
                final documents = PatientApi.asList(snapshot.data);
                if (documents.isEmpty) {
                  return const ApiEmptyView(
                    message: 'No documents have been released to you.',
                  );
                }
                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(
                      'Documents released to you',
                      style: AppText.sectionTitle,
                    ),
                    Gap.md,
                    ...documents.map((document) {
                      final title = PatientApi.field(
                        document,
                        const ['title', 'name', 'document_type', 'type'],
                        fallback: 'Released document',
                      );
                      final detail = PatientApi.field(
                        document,
                        const ['released_at', 'issued_at', 'date'],
                      );
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: AppCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(title, style: AppText.cardTitle),
                              if (detail.isNotEmpty) ...[
                                Gap.xs,
                                Text(detail, style: AppText.caption),
                              ],
                            ],
                          ),
                        ),
                      );
                    }),
                    Gap.md,
                    Text(
                      t.sickLeave_hiddenNote,
                      textAlign: TextAlign.center,
                      style: AppText.caption,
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
