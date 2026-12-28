// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Benim Günlüğüm';

  @override
  String get navHome => 'Start';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get navStats => 'Statistik';

  @override
  String get navProfile => 'Profil';

  @override
  String get loginSubtitle =>
      'Fokussiere dich auf deine Tagesziele und deinen Fortschritt';

  @override
  String get emailLabel => 'E-Mail';

  @override
  String get passwordLabel => 'Passwort';

  @override
  String get rememberMe => 'Angemeldet bleiben';

  @override
  String get forgotPassLink => 'Passwort vergessen?';

  @override
  String get loginBtn => 'Anmelden';

  @override
  String get noAccountPrompt => 'Noch kein Konto?';

  @override
  String get registerLink => 'Registrieren';

  @override
  String get registerHeadline => 'Konto Erstellen';

  @override
  String get registerSubtitle => 'Starte organisiert mit Benim Günlüğüm';

  @override
  String get fullNameLabel => 'Vollständiger Name';

  @override
  String get confirmPassLabel => 'Passwort Bestätigen';

  @override
  String get termsText =>
      'Ich akzeptiere die Nutzungsbedingungen und Datenschutzrichtlinien';

  @override
  String get registerBtn => 'Konto Erstellen';

  @override
  String get hasAccountPrompt => 'Bereits ein Konto?';

  @override
  String get loginLink => 'Anmelden';

  @override
  String get forgotHeadline => 'Passwort Zurücksetzen';

  @override
  String get forgotSubtitle =>
      'Gib deine E-Mail-Adresse ein, um einen Link zum Zurücksetzen zu erhalten.';

  @override
  String get sendResetBtn => 'Link Senden';

  @override
  String get resetSentTitle => 'E-Mail Gesendet!';

  @override
  String resetSentDesc(String email) {
    return 'Ein Link zum Zurücksetzen wurde an $email gesendet.';
  }

  @override
  String get backToLoginBtn => 'Zurück zum Login';

  @override
  String get logoutBtn => 'Abmelden';

  @override
  String snackWelcome(String name) {
    return 'Willkommen zurück, $name!';
  }

  @override
  String snackRegistered(String name) {
    return 'Konto erstellt, willkommen $name!';
  }

  @override
  String get snackResetSent => 'Link zum Zurücksetzen gesendet';

  @override
  String get snackLogout => 'Erfolgreich abgemeldet';

  @override
  String get snackPassMismatch => 'Passwörter stimmen nicht überein';

  @override
  String get dailyProgress => 'Tagesfortschritt';

  @override
  String progressText(int total, String done) {
    return '$done von $total Aufgaben erledigt';
  }

  @override
  String get todaysTasks => 'Heutige Aufgaben';

  @override
  String remainingText(int n) {
    return '$n offen';
  }

  @override
  String get upcomingTasks => 'Kommende Aufgaben';

  @override
  String get viewAll => 'Alle ansehen';

  @override
  String get fabNewTask => 'Neue Aufgabe';

  @override
  String get addTaskHeader => 'Aufgabe Hinzufügen';

  @override
  String get editTaskHeader => 'Aufgabe Bearbeiten';

  @override
  String get taskTitleLabel => 'Aufgabentitel *';

  @override
  String get taskTitlePlaceholder => 'z. B. Wochenplan abschließen';

  @override
  String get taskDescLabel => 'Beschreibung (Optional)';

  @override
  String get taskDescPlaceholder => 'Notizen oder Details hinzufügen...';

  @override
  String get dateLabel => 'Datum';

  @override
  String get dayToday => 'Heute';

  @override
  String get dayTomorrow => 'Morgen';

  @override
  String get startTimeLabel => 'Startzeit';

  @override
  String get endTimeLabel => 'Endzeit';

  @override
  String get timeRangeLabel => 'Zeitraum';

  @override
  String get categoryLabel => 'Kategorie';

  @override
  String get priorityLabel => 'Priorität';

  @override
  String get prioLow => 'Niedrig';

  @override
  String get prioMedium => 'Mittel';

  @override
  String get prioHigh => 'Hoch';

  @override
  String get reminderTitle => 'Erinnerung';

  @override
  String get reminderSub => '15 Minuten vorher benachrichtigen';

  @override
  String get cancelBtn => 'Abbrechen';

  @override
  String get saveTaskBtn => 'Speichern';

  @override
  String get updateTaskBtn => 'Aktualisieren';

  @override
  String get allFilter => 'Alle';

  @override
  String get catWork => 'Arbeit';

  @override
  String get catPersonal => 'Privat';

  @override
  String get catHealth => 'Gesundheit';

  @override
  String get catLearning => 'Lernen';

  @override
  String get emptyFilter => 'Heute keine Aufgaben in dieser Kategorie.';

  @override
  String get legendDone => '100%';

  @override
  String get legendPartial => 'Teilweise';

  @override
  String get selectedDayTasks => 'Aufgaben am gewählten Tag';

  @override
  String dayStats(int done, int pending) {
    return '$done erledigt · $pending offen';
  }

  @override
  String get noDayTasks => 'Keine Aufgaben für dieses Datum.';

  @override
  String get completionRate => 'Abschlussrate';

  @override
  String get bestDayLabel => 'Produktivster Tag';

  @override
  String get weeklyProgress => 'Wochenfortschritt';

  @override
  String get weeklySub => 'Tägliche Abschlussquote';

  @override
  String get thisWeek => 'Diese Woche';

  @override
  String get completedLabel => 'Erledigt';

  @override
  String get pendingLabel => 'Offen';

  @override
  String get categoryBreakdown => 'Kategorieübersicht';

  @override
  String get tasksUnit => 'Aufgaben';

  @override
  String get notifSection => 'Benachrichtigungen';

  @override
  String get dailyReminder => 'Tägliche Erinnerung';

  @override
  String get dailyReminderSub => 'Jeden Morgen um 08:30 erinnern';

  @override
  String get eveningSummary => 'Abendübersicht';

  @override
  String get eveningSummarySub => 'Tagesrückblick um 21:00 Uhr';

  @override
  String get appearanceSection => 'Darstellung & Sprache';

  @override
  String get darkThemeTitle => 'Dunkles Design';

  @override
  String get darkThemeSub => 'Zwischen hellem und dunklem Modus wechseln';

  @override
  String get languageTitle => 'App-Sprache';

  @override
  String get selectLangTitle => 'Sprache Wählen';

  @override
  String get editProfileTitle => 'Profil Bearbeiten';

  @override
  String get saveProfileBtn => 'Speichern';

  @override
  String get snackProfileUpdated => 'Profildaten aktualisiert';

  @override
  String get appVersionText => 'Version 1.0';

  @override
  String get statusLabel => 'Status';

  @override
  String get statusDone => 'Erledigt';

  @override
  String get statusPending => 'In Bearbeitung';

  @override
  String get markDoneBtn => 'Als Erledigt Markieren';

  @override
  String get markUndoneBtn => 'Als Offen Markieren';

  @override
  String get editBtn => 'Bearbeiten';

  @override
  String get deleteBtn => 'Löschen';

  @override
  String get okBtn => 'OK';

  @override
  String get snackDone => 'Aufgabe erledigt';

  @override
  String get snackUndone => 'Aufgabe wieder geöffnet';

  @override
  String get snackSaved => 'Neue Aufgabe hinzugefügt';

  @override
  String get snackUpdated => 'Aufgabe aktualisiert';

  @override
  String get snackDeleted => 'Aufgabe gelöscht';

  @override
  String get snackLang => 'Sprache auf Deutsch geändert';

  @override
  String get greetingMorning => 'Guten Morgen!';

  @override
  String get greetingAfternoon => 'Guten Tag!';

  @override
  String get greetingEvening => 'Guten Abend!';

  @override
  String get longDatePattern => 'EEEE, d. MMM';

  @override
  String dateWithNote(String date, String note) {
    return '$date ($note)';
  }

  @override
  String vsLastWeek(String sign, int value) {
    return '$sign$value% zur Vorwoche';
  }

  @override
  String get noLastWeekData => 'Keine Daten der Vorwoche';

  @override
  String bestDaySub(int percent) {
    return '$percent% Aufgaben erledigt';
  }

  @override
  String get noStatsYet => 'Noch keine erledigten Aufgaben';

  @override
  String streakBadge(int n) {
    return '$n-Tage-Serie';
  }

  @override
  String categoryStats(int done, int total, int percent) {
    return '$done/$total Aufgaben ($percent%)';
  }

  @override
  String get noUpcomingTasks => 'Keine anstehenden Aufgaben.';

  @override
  String get requiredField => 'Dieses Feld ist erforderlich';

  @override
  String get invalidEmail => 'Gib eine gültige E-Mail-Adresse ein';

  @override
  String passwordTooShort(int min) {
    return 'Das Passwort muss mindestens $min Zeichen lang sein';
  }

  @override
  String get termsRequired => 'Akzeptiere die Bedingungen, um fortzufahren';

  @override
  String get invalidCredentials => 'E-Mail oder Passwort ist falsch';

  @override
  String get emailInUse => 'Diese E-Mail ist bereits registriert';

  @override
  String get endBeforeStart => 'Die Endzeit muss nach der Startzeit liegen';

  @override
  String get genericError =>
      'Etwas ist schiefgelaufen, bitte versuche es erneut';

  @override
  String get retryBtn => 'Erneut versuchen';

  @override
  String get togglePasswordVisibility => 'Passwort anzeigen oder verbergen';
}
