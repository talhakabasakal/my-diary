import 'task.dart';

class TaskProgress {
  const TaskProgress({required this.done, required this.total});

  factory TaskProgress.of(Iterable<Task> tasks) => TaskProgress(
    done: tasks.where((task) => task.isCompleted).length,
    total: tasks.length,
  );

  final int done;
  final int total;

  int get pending => total - done;
  int get percent => total == 0 ? 0 : (done / total * 100).round();
  bool get isComplete => total > 0 && done == total;
}
