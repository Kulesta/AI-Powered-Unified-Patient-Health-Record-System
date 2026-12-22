import 'package:flutter/material.dart';
import '../theme.dart';
import '../styles.dart';
import '../l10n/locale_controller.dart';
import '../l10n/app_localizations.dart';

/// Wraps content in the 390px mobile frame used across all screens.
class PhoneFrame extends StatelessWidget {
  final Widget child;
  const PhoneFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightSurfaceDim,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 390),
            child: Container(
              color: AppColors.lightSurface,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// 4-locale dropdown (EN / አማ / ትግ / OM).
class LanguageToggle extends StatelessWidget {
  final Locale current;
  final ValueChanged<Locale> onChanged;
  const LanguageToggle({
    super.key,
    required this.current,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<Locale>(
      initialValue: current,
      onSelected: onChanged,
      tooltip: '',
      itemBuilder: (_) => LocaleController.supported
          .map((locale) => PopupMenuItem<Locale>(
                value: locale,
                child: Text(
                  LocaleController.nameFor(locale),
                  style: AppText.body,
                ),
              ))
          .toList(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.lightSurfaceContainerLow,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.lightOutlineVariant),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              LocaleController.labelFor(current),
              style:
                  AppTextStyles.labelSm.copyWith(color: AppColors.lightPrimary),
            ),
            const SizedBox(width: 2),
            const Icon(Icons.arrow_drop_down,
                size: 16, color: AppColors.lightPrimary),
          ],
        ),
      ),
    );
  }
}

/// Header with optional back arrow, title, subtitle, and trailing widget.
class AppHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool showBack;
  final Widget? trailing;
  final VoidCallback? onBack;

  const AppHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.showBack = false,
    this.trailing,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: const BoxDecoration(
        color: AppColors.lightSurfaceContainerLowest,
        border: Border(
          bottom: BorderSide(color: AppColors.lightOutlineVariant),
        ),
      ),
      child: Row(
        children: [
          if (showBack)
            GestureDetector(
              onTap: onBack ?? () => Navigator.of(context).maybePop(),
              behavior: HitTestBehavior.opaque,
              child: const Padding(
                padding: EdgeInsets.only(right: 8),
                child: Icon(Icons.arrow_back,
                    size: 20, color: AppColors.lightOnSurface),
              ),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.cardTitle),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(subtitle!, style: AppText.monoPrimary),
                ],
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

/// 4-item bottom navigation: Home / QR Card / Meds / Meals.
class BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return _BottomNavBar(currentIndex: currentIndex, onTap: onTap);
  }
}

class _BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _BottomNavBar({required this.currentIndex, required this.onTap});

  static const _items = [
    (Icons.home_outlined, 'nav_home'),
    (Icons.qr_code_2, 'nav_qr'),
    (Icons.medication_outlined, 'nav_meds'),
    (Icons.restaurant_outlined, 'nav_meals'),
  ];

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: const BoxDecoration(
        color: AppColors.lightSurfaceContainerLowest,
        border: Border(top: BorderSide(color: AppColors.lightOutlineVariant)),
      ),
      child: Row(
        children: List.generate(_items.length, (i) {
          final selected = i == currentIndex;
          final (icon, key) = _items[i];
          final label = _labelFor(t, key);
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: 20,
                    color: selected
                        ? AppColors.lightPrimary
                        : AppColors.lightOnSurfaceVariant,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    style: AppTextStyles.labelSm.copyWith(
                      color: selected
                          ? AppColors.lightPrimary
                          : AppColors.lightOnSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  String _labelFor(AppLocalizations t, String key) {
    switch (key) {
      case 'nav_home':
        return t.nav_home;
      case 'nav_qr':
        return t.nav_qr;
      case 'nav_meds':
        return t.nav_meds;
      case 'nav_meals':
        return t.nav_meals;
      default:
        return key;
    }
  }
}

/// Status pill (SCHEDULED / TAKEN / PENDING / APPROVED ...).
class StatusPill extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  const StatusPill({
    super.key,
    required this.label,
    required this.bg,
    required this.fg,
  });

  factory StatusPill.success(String label) => StatusPill(
        label: label,
        bg: AppColors.successContainer,
        fg: AppColors.onSuccessContainer,
      );
  factory StatusPill.info(String label) => StatusPill(
        label: label,
        bg: AppColors.infoContainer,
        fg: AppColors.onInfoContainer,
      );
  factory StatusPill.warning(String label) => StatusPill(
        label: label,
        bg: AppColors.warningContainer,
        fg: AppColors.onWarningContainer,
      );
  factory StatusPill.neutral(String label) => StatusPill(
        label: label,
        bg: AppColors.lightSurfaceContainer,
        fg: AppColors.lightOnSurfaceVariant,
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: AppTextStyles.labelSm.copyWith(color: fg)),
    );
  }
}

/// Reusable card container (white surface + border + soft shadow).
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: AppSurface.card.copyWith(
        borderRadius: BorderRadius.circular(radius),
      ),
      child: child,
    );
  }
}

/// Full-width primary button.
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final style = ElevatedButton.styleFrom(
      backgroundColor: AppColors.lightPrimary,
      foregroundColor: AppColors.lightOnPrimary,
      elevation: 0,
      minimumSize: const Size.fromHeight(44),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      textStyle: AppTextStyles.labelLg,
    );
    if (icon != null) {
      return ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 18),
        label: Text(label),
        style: style,
      );
    }
    return ElevatedButton(
      onPressed: onPressed,
      style: style,
      child: Text(label),
    );
  }
}

/// Inline banner (icon + bold lead-in + body) for warning / info messages.
class AppBanner extends StatelessWidget {
  final IconData icon;
  final String leadIn;
  final String message;
  final Color bg;
  final Color fg;

  const AppBanner({
    super.key,
    required this.icon,
    required this.leadIn,
    required this.message,
    required this.bg,
    required this.fg,
  });

  factory AppBanner.warning({
    required IconData icon,
    required String leadIn,
    required String message,
  }) =>
      AppBanner(
        icon: icon,
        leadIn: leadIn,
        message: message,
        bg: AppColors.warningContainer,
        fg: AppColors.onWarningContainer,
      );

  factory AppBanner.info({
    required IconData icon,
    required String leadIn,
    required String message,
  }) =>
      AppBanner(
        icon: icon,
        leadIn: leadIn,
        message: message,
        bg: AppColors.infoContainer,
        fg: AppColors.onInfoContainer,
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, size: 18, color: fg),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: AppTextStyles.bodySm.copyWith(color: fg),
                children: [
                  TextSpan(
                    text: '$leadIn: ',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  TextSpan(text: message),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
