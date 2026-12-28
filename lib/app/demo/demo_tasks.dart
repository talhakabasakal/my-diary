import '../../core/dates.dart';
import '../../features/tasks/data/models/task_model.dart';
import '../../features/tasks/domain/entities/task.dart';

typedef _Sample = ({
  String start,
  String end,
  String title,
  String description,
  TaskCategory category,
  TaskPriority priority,
  bool hasReminder,
});

const List<_Sample> _todaySamples = [
  (
    start: '08:30',
    end: '09:00',
    title: 'Sabah planlaması ve e-posta kontrolü',
    description:
        'Günün en öncelikli 3 hedefini netleştir ve mesajları yanıtla.',
    category: TaskCategory.work,
    priority: TaskPriority.high,
    hasReminder: true,
  ),
  (
    start: '09:30',
    end: '10:30',
    title: 'Mobil uygulama tasarım senkronizasyonu',
    description: 'MasterFabric ekibiyle kullanıcı akışı incelemesi.',
    category: TaskCategory.work,
    priority: TaskPriority.high,
    hasReminder: true,
  ),
  (
    start: '12:30',
    end: '13:00',
    title: '30 dakika tempolu yürüyüş',
    description: 'Öğle arası açık havada yürüyüş ve su molası.',
    category: TaskCategory.health,
    priority: TaskPriority.medium,
    hasReminder: true,
  ),
  (
    start: '13:30',
    end: '13:45',
    title: 'Aylık fatura ödemelerini kontrol et',
    description: 'Otomatik ödeme talimatlarını onayla.',
    category: TaskCategory.personal,
    priority: TaskPriority.low,
    hasReminder: false,
  ),
  (
    start: '15:00',
    end: '16:30',
    title: 'Çeyreklik yol haritası sunumunu hazırla',
    description: 'KPI hedefleri ve teslim takvimini ekle.',
    category: TaskCategory.work,
    priority: TaskPriority.high,
    hasReminder: true,
  ),
  (
    start: '18:00',
    end: '18:30',
    title: 'Atomik Alışkanlıklar — 20 sayfa okuma',
    description: '6. Bölüm: Ortam tasarımı notları.',
    category: TaskCategory.learning,
    priority: TaskPriority.medium,
    hasReminder: true,
  ),
  (
    start: '21:00',
    end: '21:15',
    title: 'Akşam esneme ve yarının planı',
    description: 'Uyku öncesi 15 dakikalık rahatlama rutini.',
    category: TaskCategory.health,
    priority: TaskPriority.low,
    hasReminder: false,
  ),
];

const List<_Sample> _tomorrowSamples = [
  (
    start: '10:00',
    end: '11:00',
    title: 'Müşteri demosu ön provası',
    description: 'Prototip akışının son kontrolü.',
    category: TaskCategory.work,
    priority: TaskPriority.high,
    hasReminder: true,
  ),
  (
    start: '17:30',
    end: '18:15',
    title: 'Haftalık sağlıklı market alışverişi',
    description: 'Taze sebze, meyve ve kahvaltılık listesi.',
    category: TaskCategory.personal,
    priority: TaskPriority.medium,
    hasReminder: true,
  ),
];

const _completeDays = [3, 4, 8, 10, 14, 15, 17, 21, 22, 24, 27];
const _partialDays = [7, 11, 18, 25];
const _pastTaskCount = 5;

/// The tasks shown in `docs/design`, placed relative to [now].
List<TaskModel> demoTasks(DateTime now) {
  final today = now.dateOnly;

  List<TaskModel> tasksOn(
    DateTime day,
    Iterable<_Sample> samples, {
    required int completedCount,
  }) => [
    for (final (index, sample) in samples.indexed)
      TaskModel(
        id: 'demo-${day.year}-${day.month}-${day.day}-$index',
        title: sample.title,
        description: sample.description,
        startsAt: _at(day, sample.start),
        endsAt: _at(day, sample.end),
        category: sample.category.name,
        priority: sample.priority.name,
        hasReminder: sample.hasReminder,
        isCompleted: index < completedCount,
      ),
  ];

  return [
    for (final month in [today.month - 1, today.month])
      for (final (days, completedCount) in [
        (_completeDays, _pastTaskCount),
        (_partialDays, 3),
      ])
        for (final dayOfMonth in days)
          if (DateTime(today.year, month, dayOfMonth) case final day
              when day.isBefore(today))
            ...tasksOn(
              day,
              _todaySamples.take(_pastTaskCount),
              completedCount: completedCount,
            ),
    ...tasksOn(today, _todaySamples, completedCount: 4),
    ...tasksOn(today.addDays(1), _tomorrowSamples, completedCount: 0),
  ];
}

DateTime _at(DateTime day, String time) {
  final [hour, minute] = time.split(':').map(int.parse).toList();
  return DateTime(day.year, day.month, day.day, hour, minute);
}
