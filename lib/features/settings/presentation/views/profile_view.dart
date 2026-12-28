import 'package:material_ui/material_ui.dart';

import '../../../../core/localization.dart';
import '../../../../core/result.dart';
import '../../../../core/status_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/app_message.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/app_switch.dart';
import '../../../../core/widgets/app_tag.dart';
import '../../../../core/widgets/load_state.dart';
import '../../../../core/widgets/view_model_builder.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/domain/entities/auth_exception.dart';
import '../../../auth/domain/entities/auth_user.dart';
import '../../domain/entities/app_settings.dart';
import '../view_models/profile_view_model.dart';
import '../view_models/settings_view_model.dart';
import '../widgets/edit_profile_sheet.dart';
import '../widgets/language_sheet.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({
    super.key,
    required this.createViewModel,
    required this.settingsViewModel,
  });

  final ProfileViewModel Function() createViewModel;
  final SettingsViewModel settingsViewModel;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.navProfile)),
    body: ViewModelBuilder(
      create: createViewModel,
      builder: (context, viewModel) => LoadState(
        isLoading: viewModel.isLoading,
        hasError: viewModel.hasError,
        onRetry: viewModel.load,
        builder: (context) => ListenableBuilder(
          listenable: settingsViewModel,
          builder: (context, _) => _ProfileContent(
            viewModel: viewModel,
            settingsViewModel: settingsViewModel,
          ),
        ),
      ),
    ),
  );
}

class _ProfileContent extends StatelessWidget {
  const _ProfileContent({
    required this.viewModel,
    required this.settingsViewModel,
  });

  static const _version = '1.0';

  final ProfileViewModel viewModel;
  final SettingsViewModel settingsViewModel;

  Future<void> _saveSettings(BuildContext context, AppSettings settings) async {
    final l10n = context.l10n;
    final showMessage = messengerOf(context);
    if (!await settingsViewModel.save(settings)) showMessage(l10n.genericError);
  }

  void _editProfile(BuildContext context, AuthUser user) {
    final l10n = context.l10n;
    final showMessage = messengerOf(context);
    showAppSheet(
      context,
      (sheetContext) => EditProfileSheet(
        user: user,
        onSave: (name, email) async {
          Navigator.pop(sheetContext);
          final result = await viewModel.updateProfile(
            name: name,
            email: email,
          );
          showMessage(switch (result) {
            Success() => l10n.snackProfileUpdated,
            Failure(exception: AuthException(error: AuthError.emailInUse)) =>
              l10n.emailInUse,
            Failure() => l10n.genericError,
          });
        },
      ),
    );
  }

  void _selectLanguage(BuildContext context) {
    final l10n = context.l10n;
    final showMessage = messengerOf(context);
    showAppSheet(
      context,
      (sheetContext) => LanguageSheet(
        onSelected: (code) async {
          Navigator.pop(sheetContext);
          final isSaved = await settingsViewModel.save(
            settingsViewModel.settings.copyWith(languageCode: code),
          );
          showMessage(
            isSaved
                ? lookupAppLocalizations(Locale(code)).snackLang
                : l10n.genericError,
          );
        },
      ),
    );
  }

  Future<void> _signOut(BuildContext context) async {
    final l10n = context.l10n;
    final showMessage = messengerOf(context);
    final isSignedOut = await viewModel.signOut();
    showMessage(isSignedOut ? l10n.snackLogout : l10n.genericError);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final settings = settingsViewModel.settings;
    final user = viewModel.user;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          if (user != null)
            _UserCard(
              user: user,
              streak: viewModel.streak,
              onTap: () => _editProfile(context, user),
            ),
          _SettingsGroup(
            title: l10n.notifSection,
            children: [
              _SettingRow(
                title: l10n.dailyReminder,
                subtitle: l10n.dailyReminderSub,
                trailing: AppSwitch(
                  label: l10n.dailyReminder,
                  value: settings.hasDailyReminder,
                  onChanged: (value) => _saveSettings(
                    context,
                    settings.copyWith(hasDailyReminder: value),
                  ),
                ),
              ),
              _SettingRow(
                title: l10n.eveningSummary,
                subtitle: l10n.eveningSummarySub,
                trailing: AppSwitch(
                  label: l10n.eveningSummary,
                  value: settings.hasEveningSummary,
                  onChanged: (value) => _saveSettings(
                    context,
                    settings.copyWith(hasEveningSummary: value),
                  ),
                ),
              ),
            ],
          ),
          _SettingsGroup(
            title: l10n.appearanceSection,
            children: [
              _SettingRow(
                icon: Icons.dark_mode_outlined,
                title: l10n.darkThemeTitle,
                subtitle: l10n.darkThemeSub,
                trailing: AppSwitch(
                  label: l10n.darkThemeTitle,
                  value: settings.isDarkTheme,
                  onChanged: (value) => _saveSettings(
                    context,
                    settings.copyWith(isDarkTheme: value),
                  ),
                ),
              ),
              _SettingRow(
                icon: Icons.language,
                title: l10n.languageTitle,
                subtitle: languageNames[l10n.localeName] ?? l10n.localeName,
                trailing: Icon(
                  Icons.chevron_right,
                  color: colors.onSurfaceVariant,
                ),
                onTap: () => _selectLanguage(context),
              ),
            ],
          ),
          AppCard(
            style: AppCardStyle.tonal,
            child: Row(
              spacing: 12,
              children: [
                const AppLogo(size: 40),
                Expanded(
                  child: SwitchLabel(
                    title: l10n.appTitle,
                    subtitle: l10n.appVersionText,
                  ),
                ),
                const AppTag('v$_version'),
              ],
            ),
          ),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.error,
              side: BorderSide(color: colors.error),
            ),
            onPressed: () => _signOut(context),
            icon: const Icon(Icons.logout, size: 19),
            label: Text(l10n.logoutBtn),
          ),
        ],
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  const _UserCard({
    required this.user,
    required this.streak,
    required this.onTap,
  });

  final AuthUser user;
  final int streak;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final names = user.name.split(RegExp(r'\s+'));
    final initials = [
      names.first,
      if (names.length > 1) names.last,
    ].map((name) => name.characters.take(1).string).join();
    return AppCard(
      onTap: onTap,
      child: Row(
        spacing: 12,
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: colors.primary,
            foregroundColor: colors.onPrimary,
            child: Text(
              l10n.upperCase(initials),
              style: context.texts.titleMedium?.copyWith(
                fontSize: 18,
                color: colors.onPrimary,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.name, style: context.texts.titleMedium),
                Text(
                  user.email,
                  style: context.texts.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                if (streak > 0)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: AppTag.highlighted(
                      l10n.streakBadge(streak),
                      icon: Icons.local_fire_department_outlined,
                    ),
                  ),
              ],
            ),
          ),
          Icon(Icons.edit_outlined, size: 20, color: colors.onSurfaceVariant),
        ],
      ),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 6,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 4),
        child: Text(
          title,
          style: context.texts.labelMedium?.copyWith(
            color: context.colors.primary,
          ),
        ),
      ),
      AppCard(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            for (final (index, child) in children.indexed) ...[
              if (index > 0)
                Divider(height: 1, color: context.colors.outlineVariant),
              child,
            ],
          ],
        ),
      ),
    ],
  );
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.title,
    required this.subtitle,
    required this.trailing,
    this.icon,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final Widget trailing;
  final IconData? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        spacing: 10,
        children: [
          if (icon != null) Icon(icon, color: context.colors.onSurfaceVariant),
          Expanded(
            child: SwitchLabel(title: title, subtitle: subtitle),
          ),
          trailing,
        ],
      ),
    ),
  );
}
