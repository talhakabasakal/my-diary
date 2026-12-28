import 'package:material_ui/material_ui.dart';

Future<void> showAppSheet(BuildContext context, WidgetBuilder builder) =>
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          20,
          12,
          20,
          28 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: builder(context),
      ),
    );

class SheetHeader extends StatelessWidget {
  const SheetHeader({super.key, required this.title, this.top});

  final String title;
  final Widget? top;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      spacing: 14,
      children: [
        Container(
          width: 34,
          height: 4,
          decoration: BoxDecoration(
            color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.38),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 6,
                children: [
                  ?top,
                  Text(title, style: theme.textTheme.titleLarge),
                ],
              ),
            ),
            const CloseButton(),
          ],
        ),
      ],
    );
  }
}
