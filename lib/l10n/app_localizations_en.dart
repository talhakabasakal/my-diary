// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Benim Günlüğüm';

  @override
  String get navHome => 'Home';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navStats => 'Statistics';

  @override
  String get navProfile => 'Profile';

  @override
  String get loginSubtitle =>
      'Focus on your daily goals and track your progress';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get forgotPassLink => 'Forgot Password?';

  @override
  String get loginBtn => 'Sign In';

  @override
  String get noAccountPrompt => 'Don\'t have an account?';

  @override
  String get registerLink => 'Sign Up';

  @override
  String get registerHeadline => 'Create Account';

  @override
  String get registerSubtitle =>
      'Start organizing your day with Benim Günlüğüm';

  @override
  String get fullNameLabel => 'Full Name';

  @override
  String get confirmPassLabel => 'Confirm Password';

  @override
  String get termsText => 'I agree to the Terms of Service and Privacy Policy';

  @override
  String get registerBtn => 'Create Account';

  @override
  String get hasAccountPrompt => 'Already have an account?';

  @override
  String get loginLink => 'Sign In';

  @override
  String get forgotHeadline => 'Reset Password';

  @override
  String get forgotSubtitle =>
      'Enter your registered email address and we will send you a reset link.';

  @override
  String get sendResetBtn => 'Send Reset Link';

  @override
  String get resetSentTitle => 'Email Sent!';

  @override
  String resetSentDesc(String email) {
    return 'A password reset link has been sent to $email.';
  }

  @override
  String get backToLoginBtn => 'Back to Login';

  @override
  String get logoutBtn => 'Log Out';

  @override
  String snackWelcome(String name) {
    return 'Welcome back, $name!';
  }

  @override
  String snackRegistered(String name) {
    return 'Account created, welcome $name!';
  }

  @override
  String get snackResetSent => 'Password reset link sent';

  @override
  String get snackLogout => 'Logged out successfully';

  @override
  String get snackPassMismatch => 'Passwords do not match';

  @override
  String get dailyProgress => 'Daily Progress';

  @override
  String progressText(int total, String done) {
    return '$done of $total tasks completed';
  }

  @override
  String get todaysTasks => 'Today\'s Tasks';

  @override
  String remainingText(int n) {
    return '$n remaining';
  }

  @override
  String get upcomingTasks => 'Upcoming Tasks';

  @override
  String get viewAll => 'View all';

  @override
  String get fabNewTask => 'New Task';

  @override
  String get addTaskHeader => 'Add Task';

  @override
  String get editTaskHeader => 'Edit Task';

  @override
  String get taskTitleLabel => 'Task Title *';

  @override
  String get taskTitlePlaceholder => 'e.g., Finalize weekly sprint plan';

  @override
  String get taskDescLabel => 'Description (Optional)';

  @override
  String get taskDescPlaceholder => 'Add notes or subtasks...';

  @override
  String get dateLabel => 'Date';

  @override
  String get dayToday => 'Today';

  @override
  String get dayTomorrow => 'Tomorrow';

  @override
  String get startTimeLabel => 'Start Time';

  @override
  String get endTimeLabel => 'End Time';

  @override
  String get timeRangeLabel => 'Time Range';

  @override
  String get categoryLabel => 'Category';

  @override
  String get priorityLabel => 'Priority';

  @override
  String get prioLow => 'Low';

  @override
  String get prioMedium => 'Medium';

  @override
  String get prioHigh => 'High';

  @override
  String get reminderTitle => 'Reminder';

  @override
  String get reminderSub => 'Notify 15 minutes before start';

  @override
  String get cancelBtn => 'Cancel';

  @override
  String get saveTaskBtn => 'Save Task';

  @override
  String get updateTaskBtn => 'Update Task';

  @override
  String get allFilter => 'All';

  @override
  String get catWork => 'Work';

  @override
  String get catPersonal => 'Personal';

  @override
  String get catHealth => 'Health';

  @override
  String get catLearning => 'Learning';

  @override
  String get emptyFilter => 'No tasks in this category today.';

  @override
  String get legendDone => '100%';

  @override
  String get legendPartial => 'Partial';

  @override
  String get selectedDayTasks => 'Selected Date Tasks';

  @override
  String dayStats(int done, int pending) {
    return '$done completed · $pending pending';
  }

  @override
  String get noDayTasks => 'No tasks recorded for this date.';

  @override
  String get completionRate => 'Completion Rate';

  @override
  String get bestDayLabel => 'Most Productive';

  @override
  String get weeklyProgress => 'Weekly Progress';

  @override
  String get weeklySub => 'Daily completion percentage';

  @override
  String get thisWeek => 'This Week';

  @override
  String get completedLabel => 'Completed';

  @override
  String get pendingLabel => 'Pending';

  @override
  String get categoryBreakdown => 'Category Breakdown';

  @override
  String get tasksUnit => 'tasks';

  @override
  String get notifSection => 'Notification Preferences';

  @override
  String get dailyReminder => 'Daily Reminder';

  @override
  String get dailyReminderSub => 'Remind morning schedule at 08:30';

  @override
  String get eveningSummary => 'Evening Summary';

  @override
  String get eveningSummarySub => 'Daily wrap-up notification at 21:00';

  @override
  String get appearanceSection => 'Appearance & Language';

  @override
  String get darkThemeTitle => 'Dark Theme';

  @override
  String get darkThemeSub => 'Switch between light and dark mode';

  @override
  String get languageTitle => 'App Language';

  @override
  String get selectLangTitle => 'Select App Language';

  @override
  String get editProfileTitle => 'Edit Profile Info';

  @override
  String get saveProfileBtn => 'Save';

  @override
  String get snackProfileUpdated => 'Profile information updated';

  @override
  String get appVersionText => 'Version 1.0';

  @override
  String get statusLabel => 'Status';

  @override
  String get statusDone => 'Completed';

  @override
  String get statusPending => 'In Progress';

  @override
  String get markDoneBtn => 'Mark as Completed';

  @override
  String get markUndoneBtn => 'Mark as Incomplete';

  @override
  String get editBtn => 'Edit';

  @override
  String get deleteBtn => 'Delete';

  @override
  String get okBtn => 'OK';

  @override
  String get snackDone => 'Task marked as completed';

  @override
  String get snackUndone => 'Task moved back to active';

  @override
  String get snackSaved => 'New task added';

  @override
  String get snackUpdated => 'Task updated';

  @override
  String get snackDeleted => 'Task deleted';

  @override
  String get snackLang => 'Language set to English';

  @override
  String get greetingMorning => 'Good morning!';

  @override
  String get greetingAfternoon => 'Good afternoon!';

  @override
  String get greetingEvening => 'Good evening!';

  @override
  String get longDatePattern => 'EEEE, MMM d';

  @override
  String dateWithNote(String date, String note) {
    return '$date ($note)';
  }

  @override
  String vsLastWeek(String sign, int value) {
    return '$sign$value% vs last week';
  }

  @override
  String get noLastWeekData => 'No data for last week';

  @override
  String bestDaySub(int percent) {
    return '$percent% tasks completed';
  }

  @override
  String get noStatsYet => 'No completed tasks yet';

  @override
  String streakBadge(int n) {
    return '$n-Day Streak';
  }

  @override
  String categoryStats(int done, int total, int percent) {
    return '$done/$total tasks ($percent%)';
  }

  @override
  String get noUpcomingTasks => 'No upcoming tasks.';

  @override
  String get requiredField => 'This field is required';

  @override
  String get invalidEmail => 'Enter a valid email address';

  @override
  String passwordTooShort(int min) {
    return 'Password must be at least $min characters';
  }

  @override
  String get termsRequired => 'Accept the terms to continue';

  @override
  String get invalidCredentials => 'Incorrect email or password';

  @override
  String get emailInUse => 'This email is already registered';

  @override
  String get endBeforeStart => 'End time must be after start time';

  @override
  String get genericError => 'Something went wrong, please try again';

  @override
  String get retryBtn => 'Try Again';

  @override
  String get togglePasswordVisibility => 'Show or hide password';
}
