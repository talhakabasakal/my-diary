import 'package:material_ui/material_ui.dart';

import '../../../../core/localization.dart';
import '../../../../core/status_colors.dart';
import '../../../../core/widgets/app_sheet.dart';

const languageNames = {
  'tr': 'Türkçe (TR)',
  'en': 'English (US)',
  'es': 'Español (ES)',
  'de': 'Deutsch (DE)',
};

class LanguageSheet extends StatelessWidget {
  const LanguageSheet({super.key, required this.onSelected});

  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 8,
    children: [
      SheetHeader(title: context.l10n.selectLangTitle),
      for (final MapEntry(key: code, value: name) in languageNames.entries)
        _LanguageTile(
          name: name,
          isSelected: code == context.l10n.localeName,
          onTap: () => onSelected(code),
        ),
    ],
  );
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.name,
    required this.isSelected,
    required this.onTap,
  });

  final String name;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ListTile(
      onTap: onTap,
      selected: isSelected,
      title: Text(name, style: context.texts.titleSmall),
      trailing: isSelected
          ? const Icon(Icons.check_circle_outline, size: 20)
          : null,
      selectedColor: colors.onSecondaryContainer,
      selectedTileColor: colors.secondaryContainer,
      tileColor: colors.surfaceContainerLowest,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14),
      minTileHeight: 46,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected ? Colors.transparent : colors.outlineVariant,
        ),
      ),
    );
  }
}
