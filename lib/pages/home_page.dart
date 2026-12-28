import 'package:material_ui/material_ui.dart';

import '../models/habit.dart';
import '../widgets/daily_habits_container.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Habit> _habits = [
    const Habit(title: 'Su iç', icon: Icons.water_drop_outlined),
    const Habit(title: 'Egzersiz yap', icon: Icons.fitness_center),
    const Habit(title: 'Kitap oku', icon: Icons.menu_book),
    const Habit(title: 'Meditasyon yap', icon: Icons.self_improvement),
    const Habit(title: 'Günlük yaz', icon: Icons.edit_note),
  ];

  void _toggleHabit(int index) {
    setState(() {
      final habit = _habits[index];
      _habits[index] = habit.copyWith(isCompleted: !habit.isCompleted);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Benim Günlüğüm')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: DailyHabitsContainer(habits: _habits, onToggle: _toggleHabit),
        ),
      ),
    );
  }
}
