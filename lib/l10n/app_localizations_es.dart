// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Benim Günlüğüm';

  @override
  String get navHome => 'Inicio';

  @override
  String get navCalendar => 'Calendario';

  @override
  String get navStats => 'Estadísticas';

  @override
  String get navProfile => 'Perfil';

  @override
  String get loginSubtitle =>
      'Enfócate en tus metas diarias y sigue tu progreso';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get rememberMe => 'Recordarme';

  @override
  String get forgotPassLink => '¿Olvidaste tu contraseña?';

  @override
  String get loginBtn => 'Iniciar Sesión';

  @override
  String get noAccountPrompt => '¿No tienes cuenta?';

  @override
  String get registerLink => 'Regístrate';

  @override
  String get registerHeadline => 'Crear Cuenta';

  @override
  String get registerSubtitle => 'Organiza tu día con Benim Günlüğüm';

  @override
  String get fullNameLabel => 'Nombre Completo';

  @override
  String get confirmPassLabel => 'Confirmar Contraseña';

  @override
  String get termsText =>
      'Acepto los Términos de servicio y la Política de privacidad';

  @override
  String get registerBtn => 'Registrarse';

  @override
  String get hasAccountPrompt => '¿Ya tienes una cuenta?';

  @override
  String get loginLink => 'Iniciar Sesión';

  @override
  String get forgotHeadline => 'Restablecer Contraseña';

  @override
  String get forgotSubtitle =>
      'Ingresa tu correo registrado y te enviaremos un enlace de recuperación.';

  @override
  String get sendResetBtn => 'Enviar Enlace';

  @override
  String get resetSentTitle => '¡Correo Enviado!';

  @override
  String resetSentDesc(String email) {
    return 'Se envió un enlace de recuperación a $email.';
  }

  @override
  String get backToLoginBtn => 'Volver al Inicio';

  @override
  String get logoutBtn => 'Cerrar Sesión';

  @override
  String snackWelcome(String name) {
    return '¡Bienvenido, $name!';
  }

  @override
  String snackRegistered(String name) {
    return 'Cuenta creada, ¡bienvenido $name!';
  }

  @override
  String get snackResetSent => 'Enlace de recuperación enviado';

  @override
  String get snackLogout => 'Sesión cerrada';

  @override
  String get snackPassMismatch => 'Las contraseñas no coinciden';

  @override
  String get dailyProgress => 'Progreso Diario';

  @override
  String progressText(int total, String done) {
    return '$done de $total tareas completadas';
  }

  @override
  String get todaysTasks => 'Tareas de Hoy';

  @override
  String remainingText(int n) {
    return '$n pendientes';
  }

  @override
  String get upcomingTasks => 'Próximas Tareas';

  @override
  String get viewAll => 'Ver todo';

  @override
  String get fabNewTask => 'Nueva Tarea';

  @override
  String get addTaskHeader => 'Añadir Tarea';

  @override
  String get editTaskHeader => 'Editar Tarea';

  @override
  String get taskTitleLabel => 'Título de la Tarea *';

  @override
  String get taskTitlePlaceholder => 'ej., Completar plan semanal';

  @override
  String get taskDescLabel => 'Descripción (Opcional)';

  @override
  String get taskDescPlaceholder => 'Añade notas o detalles...';

  @override
  String get dateLabel => 'Fecha';

  @override
  String get dayToday => 'Hoy';

  @override
  String get dayTomorrow => 'Mañana';

  @override
  String get startTimeLabel => 'Inicio';

  @override
  String get endTimeLabel => 'Fin';

  @override
  String get timeRangeLabel => 'Horario';

  @override
  String get categoryLabel => 'Categoría';

  @override
  String get priorityLabel => 'Prioridad';

  @override
  String get prioLow => 'Baja';

  @override
  String get prioMedium => 'Media';

  @override
  String get prioHigh => 'Alta';

  @override
  String get reminderTitle => 'Recordatorio';

  @override
  String get reminderSub => 'Notificar 15 minutos antes';

  @override
  String get cancelBtn => 'Cancelar';

  @override
  String get saveTaskBtn => 'Guardar Tarea';

  @override
  String get updateTaskBtn => 'Actualizar Tarea';

  @override
  String get allFilter => 'Todas';

  @override
  String get catWork => 'Trabajo';

  @override
  String get catPersonal => 'Personal';

  @override
  String get catHealth => 'Salud';

  @override
  String get catLearning => 'Estudio';

  @override
  String get emptyFilter => 'No hay tareas en esta categoría hoy.';

  @override
  String get legendDone => '100%';

  @override
  String get legendPartial => 'Parcial';

  @override
  String get selectedDayTasks => 'Tareas del Día Seleccionado';

  @override
  String dayStats(int done, int pending) {
    return '$done completadas · $pending pendientes';
  }

  @override
  String get noDayTasks => 'No hay tareas registradas para esta fecha.';

  @override
  String get completionRate => 'Tasa de Éxito';

  @override
  String get bestDayLabel => 'Más Productivo';

  @override
  String get weeklyProgress => 'Progreso Semanal';

  @override
  String get weeklySub => 'Porcentaje diario completado';

  @override
  String get thisWeek => 'Esta Semana';

  @override
  String get completedLabel => 'Completadas';

  @override
  String get pendingLabel => 'Pendientes';

  @override
  String get categoryBreakdown => 'Desglose por Categoría';

  @override
  String get tasksUnit => 'tareas';

  @override
  String get notifSection => 'Notificaciones';

  @override
  String get dailyReminder => 'Recordatorio Diario';

  @override
  String get dailyReminderSub => 'Recordar plan cada mañana a las 08:30';

  @override
  String get eveningSummary => 'Resumen Nocturno';

  @override
  String get eveningSummarySub => 'Evaluación diaria a las 21:00';

  @override
  String get appearanceSection => 'Apariencia e Idioma';

  @override
  String get darkThemeTitle => 'Tema Oscuro';

  @override
  String get darkThemeSub => 'Cambiar entre modo claro y oscuro';

  @override
  String get languageTitle => 'Idioma de la App';

  @override
  String get selectLangTitle => 'Seleccionar Idioma';

  @override
  String get editProfileTitle => 'Editar Perfil';

  @override
  String get saveProfileBtn => 'Guardar';

  @override
  String get snackProfileUpdated => 'Perfil actualizado';

  @override
  String get appVersionText => 'Versión 1.0';

  @override
  String get statusLabel => 'Estado';

  @override
  String get statusDone => 'Completada';

  @override
  String get statusPending => 'En Progreso';

  @override
  String get markDoneBtn => 'Marcar como Completada';

  @override
  String get markUndoneBtn => 'Marcar como Pendiente';

  @override
  String get editBtn => 'Editar';

  @override
  String get deleteBtn => 'Eliminar';

  @override
  String get okBtn => 'Aceptar';

  @override
  String get snackDone => 'Tarea completada';

  @override
  String get snackUndone => 'Tarea reabierta';

  @override
  String get snackSaved => 'Nueva tarea guardada';

  @override
  String get snackUpdated => 'Tarea actualizada';

  @override
  String get snackDeleted => 'Tarea eliminada';

  @override
  String get snackLang => 'Idioma cambiado a Español';

  @override
  String get greetingMorning => '¡Buenos días!';

  @override
  String get greetingAfternoon => '¡Buenas tardes!';

  @override
  String get greetingEvening => '¡Buenas noches!';

  @override
  String get longDatePattern => 'EEEE, d \'de\' MMM';

  @override
  String dateWithNote(String date, String note) {
    return '$date ($note)';
  }

  @override
  String vsLastWeek(String sign, int value) {
    return '$sign$value% vs. semana anterior';
  }

  @override
  String get noLastWeekData => 'Sin datos de la semana anterior';

  @override
  String bestDaySub(int percent) {
    return '$percent% de tareas completadas';
  }

  @override
  String get noStatsYet => 'Aún no hay tareas completadas';

  @override
  String streakBadge(int n) {
    return 'Racha de $n días';
  }

  @override
  String categoryStats(int done, int total, int percent) {
    return '$done/$total tareas ($percent%)';
  }

  @override
  String get noUpcomingTasks => 'No hay tareas próximas.';

  @override
  String get requiredField => 'Este campo es obligatorio';

  @override
  String get invalidEmail => 'Introduce un correo electrónico válido';

  @override
  String passwordTooShort(int min) {
    return 'La contraseña debe tener al menos $min caracteres';
  }

  @override
  String get termsRequired => 'Acepta los términos para continuar';

  @override
  String get invalidCredentials => 'Correo o contraseña incorrectos';

  @override
  String get emailInUse => 'Este correo ya está registrado';

  @override
  String get endBeforeStart => 'La hora de fin debe ser posterior al inicio';

  @override
  String get genericError => 'Algo salió mal, inténtalo de nuevo';

  @override
  String get retryBtn => 'Reintentar';

  @override
  String get togglePasswordVisibility => 'Mostrar u ocultar contraseña';
}
