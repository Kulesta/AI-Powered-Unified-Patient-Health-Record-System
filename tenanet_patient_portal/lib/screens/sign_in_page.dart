import 'package:flutter/material.dart';

import '../core/l10n/app_localizations.dart';
import '../core/l10n/locale_scope.dart';
import '../core/styles.dart';
import '../core/theme.dart';
import '../core/widgets/app_shell.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key, this.sessionError, this.onRetrySession});

  final String? sessionError;
  final VoidCallback? onRetrySession;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return PhoneFrame(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: AppColors.lightPrimary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.favorite,
                            color: AppColors.lightOnPrimary, size: 18),
                      ),
                      Gap.hSm,
                      Expanded(
                        child: Text(t.appTitle, style: AppText.cardTitle),
                      ),
                    ],
                  ),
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(t.signIn_title, style: AppText.heading),
                  Gap.xs,
                  Text(t.signIn_subtitle, style: AppText.bodyMuted),
                  Gap.xl,
                  AppBanner.warning(
                    icon: Icons.lock_outline,
                    leadIn: t.signIn_verifyRequiredLead,
                    message: t.signIn_verifyRequiredBody,
                  ),
                  Gap.lg,
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Sign-in is not available yet',
                            style: AppText.cardTitle),
                        Gap.sm,
                        Text(
                          'The backend lists a patient login endpoint, but '
                          'its request and token response schemas are not '
                          'provided. The approved patient verification method '
                          'is also unresolved. No patient ID, OTP, Fayda '
                          'credential, or verification result is submitted '
                          'or assumed here. Registration and secure-linking '
                          'request schemas are also unavailable, so those '
                          'flows are not guessed.',
                          style: AppText.body,
                        ),
                        if (sessionError != null) ...[
                          Gap.md,
                          Text(
                            'The saved session could not be verified: '
                            '$sessionError',
                            style: AppText.body.copyWith(
                              color: AppColors.onWarningContainer,
                            ),
                          ),
                          if (onRetrySession != null) ...[
                            Gap.sm,
                            OutlinedButton(
                              onPressed: onRetrySession,
                              child: const Text('Retry session check'),
                            ),
                          ],
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              t.signIn_footer,
              textAlign: TextAlign.center,
              style: AppText.caption,
            ),
          ),
        ],
      ),
    );
  }
}
