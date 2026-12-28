import 'package:material_ui/material_ui.dart';

class Habit {
  const Habit({
    required this.title,
    required this.icon,
    this.isCompleted = false,
  });

  final String title;
  final IconData icon;
  final bool isCompleted;

  Habit copyWith({bool? isCompleted}) => Habit(
    title: title,
    icon: icon,
    isCompleted: isCompleted ?? this.isCompleted,
  );
}
