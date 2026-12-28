import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('tr'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In tr, this message translates to:
  /// **'Benim Günlüğüm'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In tr, this message translates to:
  /// **'Ana Sayfa'**
  String get navHome;

  /// No description provided for @navCalendar.
  ///
  /// In tr, this message translates to:
  /// **'Takvim'**
  String get navCalendar;

  /// No description provided for @navStats.
  ///
  /// In tr, this message translates to:
  /// **'İstatistik'**
  String get navStats;

  /// No description provided for @navProfile.
  ///
  /// In tr, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @loginSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Günlük hedeflerine odaklan ve ilerlemeni takip et'**
  String get loginSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In tr, this message translates to:
  /// **'E-posta'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In tr, this message translates to:
  /// **'Şifre'**
  String get passwordLabel;

  /// No description provided for @rememberMe.
  ///
  /// In tr, this message translates to:
  /// **'Beni Hatırla'**
  String get rememberMe;

  /// No description provided for @forgotPassLink.
  ///
  /// In tr, this message translates to:
  /// **'Şifremi Unuttum?'**
  String get forgotPassLink;

  /// No description provided for @loginBtn.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Yap'**
  String get loginBtn;

  /// No description provided for @noAccountPrompt.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın yok mu?'**
  String get noAccountPrompt;

  /// No description provided for @registerLink.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt Ol'**
  String get registerLink;

  /// No description provided for @registerHeadline.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Hesap Oluştur'**
  String get registerHeadline;

  /// No description provided for @registerSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Benim Günlüğüm ile planlı yaşamaya başla'**
  String get registerSubtitle;

  /// No description provided for @fullNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ad Soyad'**
  String get fullNameLabel;

  /// No description provided for @confirmPassLabel.
  ///
  /// In tr, this message translates to:
  /// **'Şifre Tekrar'**
  String get confirmPassLabel;

  /// No description provided for @termsText.
  ///
  /// In tr, this message translates to:
  /// **'Kullanım koşullarını ve gizlilik politikasını kabul ediyorum'**
  String get termsText;

  /// No description provided for @registerBtn.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt Ol'**
  String get registerBtn;

  /// No description provided for @hasAccountPrompt.
  ///
  /// In tr, this message translates to:
  /// **'Zaten hesabın var mı?'**
  String get hasAccountPrompt;

  /// No description provided for @loginLink.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Yap'**
  String get loginLink;

  /// No description provided for @forgotHeadline.
  ///
  /// In tr, this message translates to:
  /// **'Şifre Sıfırlama'**
  String get forgotHeadline;

  /// No description provided for @forgotSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Kayıtlı e-posta adresini gir, şifre sıfırlama bağlantısını hemen gönderelim.'**
  String get forgotSubtitle;

  /// No description provided for @sendResetBtn.
  ///
  /// In tr, this message translates to:
  /// **'Sıfırlama Bağlantısı Gönder'**
  String get sendResetBtn;

  /// No description provided for @resetSentTitle.
  ///
  /// In tr, this message translates to:
  /// **'E-posta Gönderildi!'**
  String get resetSentTitle;

  /// No description provided for @resetSentDesc.
  ///
  /// In tr, this message translates to:
  /// **'{email} adresine şifre sıfırlama bağlantısı iletildi.'**
  String resetSentDesc(String email);

  /// No description provided for @backToLoginBtn.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Ekranına Dön'**
  String get backToLoginBtn;

  /// No description provided for @logoutBtn.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış Yap'**
  String get logoutBtn;

  /// No description provided for @snackWelcome.
  ///
  /// In tr, this message translates to:
  /// **'Hoş geldin, {name}!'**
  String snackWelcome(String name);

  /// No description provided for @snackRegistered.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın oluşturuldu, hoş geldin {name}!'**
  String snackRegistered(String name);

  /// No description provided for @snackResetSent.
  ///
  /// In tr, this message translates to:
  /// **'Şifre sıfırlama bağlantısı gönderildi'**
  String get snackResetSent;

  /// No description provided for @snackLogout.
  ///
  /// In tr, this message translates to:
  /// **'Oturum kapatıldı'**
  String get snackLogout;

  /// No description provided for @snackPassMismatch.
  ///
  /// In tr, this message translates to:
  /// **'Şifreler eşleşmiyor'**
  String get snackPassMismatch;

  /// No description provided for @dailyProgress.
  ///
  /// In tr, this message translates to:
  /// **'Günlük İlerleme'**
  String get dailyProgress;

  /// No description provided for @progressText.
  ///
  /// In tr, this message translates to:
  /// **'{total} görevden {done} tamamlandı'**
  String progressText(int total, String done);

  /// No description provided for @todaysTasks.
  ///
  /// In tr, this message translates to:
  /// **'Bugünün Görevleri'**
  String get todaysTasks;

  /// No description provided for @remainingText.
  ///
  /// In tr, this message translates to:
  /// **'{n} görev kaldı'**
  String remainingText(int n);

  /// No description provided for @upcomingTasks.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşan Görevler'**
  String get upcomingTasks;

  /// No description provided for @viewAll.
  ///
  /// In tr, this message translates to:
  /// **'Tümünü gör'**
  String get viewAll;

  /// No description provided for @fabNewTask.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Görev'**
  String get fabNewTask;

  /// No description provided for @addTaskHeader.
  ///
  /// In tr, this message translates to:
  /// **'Görev Ekle'**
  String get addTaskHeader;

  /// No description provided for @editTaskHeader.
  ///
  /// In tr, this message translates to:
  /// **'Görevi Düzenle'**
  String get editTaskHeader;

  /// No description provided for @taskTitleLabel.
  ///
  /// In tr, this message translates to:
  /// **'Görev Başlığı *'**
  String get taskTitleLabel;

  /// No description provided for @taskTitlePlaceholder.
  ///
  /// In tr, this message translates to:
  /// **'örn. Haftalık sprint planını tamamla'**
  String get taskTitlePlaceholder;

  /// No description provided for @taskDescLabel.
  ///
  /// In tr, this message translates to:
  /// **'Açıklama (İsteğe Bağlı)'**
  String get taskDescLabel;

  /// No description provided for @taskDescPlaceholder.
  ///
  /// In tr, this message translates to:
  /// **'Notlar veya alt adımlar ekleyin...'**
  String get taskDescPlaceholder;

  /// No description provided for @dateLabel.
  ///
  /// In tr, this message translates to:
  /// **'Tarih'**
  String get dateLabel;

  /// No description provided for @dayToday.
  ///
  /// In tr, this message translates to:
  /// **'Bugün'**
  String get dayToday;

  /// No description provided for @dayTomorrow.
  ///
  /// In tr, this message translates to:
  /// **'Yarın'**
  String get dayTomorrow;

  /// No description provided for @startTimeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Başlangıç'**
  String get startTimeLabel;

  /// No description provided for @endTimeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Bitiş'**
  String get endTimeLabel;

  /// No description provided for @timeRangeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Saat Aralığı'**
  String get timeRangeLabel;

  /// No description provided for @categoryLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kategori'**
  String get categoryLabel;

  /// No description provided for @priorityLabel.
  ///
  /// In tr, this message translates to:
  /// **'Öncelik'**
  String get priorityLabel;

  /// No description provided for @prioLow.
  ///
  /// In tr, this message translates to:
  /// **'Düşük'**
  String get prioLow;

  /// No description provided for @prioMedium.
  ///
  /// In tr, this message translates to:
  /// **'Orta'**
  String get prioMedium;

  /// No description provided for @prioHigh.
  ///
  /// In tr, this message translates to:
  /// **'Yüksek'**
  String get prioHigh;

  /// No description provided for @reminderTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hatırlatıcı'**
  String get reminderTitle;

  /// No description provided for @reminderSub.
  ///
  /// In tr, this message translates to:
  /// **'15 dakika önce bildirim gönder'**
  String get reminderSub;

  /// No description provided for @cancelBtn.
  ///
  /// In tr, this message translates to:
  /// **'İptal'**
  String get cancelBtn;

  /// No description provided for @saveTaskBtn.
  ///
  /// In tr, this message translates to:
  /// **'Görevi Kaydet'**
  String get saveTaskBtn;

  /// No description provided for @updateTaskBtn.
  ///
  /// In tr, this message translates to:
  /// **'Görevi Güncelle'**
  String get updateTaskBtn;

  /// No description provided for @allFilter.
  ///
  /// In tr, this message translates to:
  /// **'Tümü'**
  String get allFilter;

  /// No description provided for @catWork.
  ///
  /// In tr, this message translates to:
  /// **'İş'**
  String get catWork;

  /// No description provided for @catPersonal.
  ///
  /// In tr, this message translates to:
  /// **'Kişisel'**
  String get catPersonal;

  /// No description provided for @catHealth.
  ///
  /// In tr, this message translates to:
  /// **'Sağlık'**
  String get catHealth;

  /// No description provided for @catLearning.
  ///
  /// In tr, this message translates to:
  /// **'Eğitim'**
  String get catLearning;

  /// No description provided for @emptyFilter.
  ///
  /// In tr, this message translates to:
  /// **'Bu kategoride bugün görev bulunmuyor.'**
  String get emptyFilter;

  /// No description provided for @legendDone.
  ///
  /// In tr, this message translates to:
  /// **'%100'**
  String get legendDone;

  /// No description provided for @legendPartial.
  ///
  /// In tr, this message translates to:
  /// **'Kısmi'**
  String get legendPartial;

  /// No description provided for @selectedDayTasks.
  ///
  /// In tr, this message translates to:
  /// **'Seçili Günün Görevleri'**
  String get selectedDayTasks;

  /// No description provided for @dayStats.
  ///
  /// In tr, this message translates to:
  /// **'{done} tamamlandı · {pending} bekliyor'**
  String dayStats(int done, int pending);

  /// No description provided for @noDayTasks.
  ///
  /// In tr, this message translates to:
  /// **'Bu tarih için kayıtlı görev bulunmuyor.'**
  String get noDayTasks;

  /// No description provided for @completionRate.
  ///
  /// In tr, this message translates to:
  /// **'Tamamlama Oranı'**
  String get completionRate;

  /// No description provided for @bestDayLabel.
  ///
  /// In tr, this message translates to:
  /// **'En Verimli Gün'**
  String get bestDayLabel;

  /// No description provided for @weeklyProgress.
  ///
  /// In tr, this message translates to:
  /// **'Haftalık İlerleme'**
  String get weeklyProgress;

  /// No description provided for @weeklySub.
  ///
  /// In tr, this message translates to:
  /// **'Günlük tamamlanma yüzdesi'**
  String get weeklySub;

  /// No description provided for @thisWeek.
  ///
  /// In tr, this message translates to:
  /// **'Bu Hafta'**
  String get thisWeek;

  /// No description provided for @completedLabel.
  ///
  /// In tr, this message translates to:
  /// **'Tamamlanan'**
  String get completedLabel;

  /// No description provided for @pendingLabel.
  ///
  /// In tr, this message translates to:
  /// **'Bekleyen'**
  String get pendingLabel;

  /// No description provided for @categoryBreakdown.
  ///
  /// In tr, this message translates to:
  /// **'Kategori Dağılımı'**
  String get categoryBreakdown;

  /// No description provided for @tasksUnit.
  ///
  /// In tr, this message translates to:
  /// **'görev'**
  String get tasksUnit;

  /// No description provided for @notifSection.
  ///
  /// In tr, this message translates to:
  /// **'Bildirim Tercihleri'**
  String get notifSection;

  /// No description provided for @dailyReminder.
  ///
  /// In tr, this message translates to:
  /// **'Günlük Hatırlatıcı'**
  String get dailyReminder;

  /// No description provided for @dailyReminderSub.
  ///
  /// In tr, this message translates to:
  /// **'Her sabah 08:30\'da planı hatırlat'**
  String get dailyReminderSub;

  /// No description provided for @eveningSummary.
  ///
  /// In tr, this message translates to:
  /// **'Akşam Özeti'**
  String get eveningSummary;

  /// No description provided for @eveningSummarySub.
  ///
  /// In tr, this message translates to:
  /// **'21:00\'de gün sonu değerlendirmesi'**
  String get eveningSummarySub;

  /// No description provided for @appearanceSection.
  ///
  /// In tr, this message translates to:
  /// **'Görünüm ve Dil'**
  String get appearanceSection;

  /// No description provided for @darkThemeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Karanlık Tema'**
  String get darkThemeTitle;

  /// No description provided for @darkThemeSub.
  ///
  /// In tr, this message translates to:
  /// **'Açık ve koyu görünüm arasında geç'**
  String get darkThemeSub;

  /// No description provided for @languageTitle.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama Dili'**
  String get languageTitle;

  /// No description provided for @selectLangTitle.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama Dili Seçin'**
  String get selectLangTitle;

  /// No description provided for @editProfileTitle.
  ///
  /// In tr, this message translates to:
  /// **'Profil Bilgilerini Düzenle'**
  String get editProfileTitle;

  /// No description provided for @saveProfileBtn.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get saveProfileBtn;

  /// No description provided for @snackProfileUpdated.
  ///
  /// In tr, this message translates to:
  /// **'Profil bilgileri güncellendi'**
  String get snackProfileUpdated;

  /// No description provided for @appVersionText.
  ///
  /// In tr, this message translates to:
  /// **'Sürüm 1.0'**
  String get appVersionText;

  /// No description provided for @statusLabel.
  ///
  /// In tr, this message translates to:
  /// **'Durum'**
  String get statusLabel;

  /// No description provided for @statusDone.
  ///
  /// In tr, this message translates to:
  /// **'Tamamlandı'**
  String get statusDone;

  /// No description provided for @statusPending.
  ///
  /// In tr, this message translates to:
  /// **'Devam Ediyor'**
  String get statusPending;

  /// No description provided for @markDoneBtn.
  ///
  /// In tr, this message translates to:
  /// **'Tamamlandı Olarak İşaretle'**
  String get markDoneBtn;

  /// No description provided for @markUndoneBtn.
  ///
  /// In tr, this message translates to:
  /// **'Tamamlanmadı Olarak İşaretle'**
  String get markUndoneBtn;

  /// No description provided for @editBtn.
  ///
  /// In tr, this message translates to:
  /// **'Düzenle'**
  String get editBtn;

  /// No description provided for @deleteBtn.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get deleteBtn;

  /// No description provided for @okBtn.
  ///
  /// In tr, this message translates to:
  /// **'Tamam'**
  String get okBtn;

  /// No description provided for @snackDone.
  ///
  /// In tr, this message translates to:
  /// **'Görev tamamlandı olarak işaretlendi'**
  String get snackDone;

  /// No description provided for @snackUndone.
  ///
  /// In tr, this message translates to:
  /// **'Görev tekrar aktif listeye alındı'**
  String get snackUndone;

  /// No description provided for @snackSaved.
  ///
  /// In tr, this message translates to:
  /// **'Yeni görev başarıyla eklendi'**
  String get snackSaved;

  /// No description provided for @snackUpdated.
  ///
  /// In tr, this message translates to:
  /// **'Görev güncellendi'**
  String get snackUpdated;

  /// No description provided for @snackDeleted.
  ///
  /// In tr, this message translates to:
  /// **'Görev silindi'**
  String get snackDeleted;

  /// No description provided for @snackLang.
  ///
  /// In tr, this message translates to:
  /// **'Dil Türkçe olarak ayarlandı'**
  String get snackLang;

  /// No description provided for @greetingMorning.
  ///
  /// In tr, this message translates to:
  /// **'Günaydın!'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In tr, this message translates to:
  /// **'İyi günler!'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In tr, this message translates to:
  /// **'İyi akşamlar!'**
  String get greetingEvening;

  /// No description provided for @longDatePattern.
  ///
  /// In tr, this message translates to:
  /// **'EEEE, d MMMM'**
  String get longDatePattern;

  /// No description provided for @dateWithNote.
  ///
  /// In tr, this message translates to:
  /// **'{date} ({note})'**
  String dateWithNote(String date, String note);

  /// No description provided for @vsLastWeek.
  ///
  /// In tr, this message translates to:
  /// **'Geçen haftaya göre {sign}%{value}'**
  String vsLastWeek(String sign, int value);

  /// No description provided for @noLastWeekData.
  ///
  /// In tr, this message translates to:
  /// **'Geçen hafta için veri yok'**
  String get noLastWeekData;

  /// No description provided for @bestDaySub.
  ///
  /// In tr, this message translates to:
  /// **'%{percent} görev tamamlandı'**
  String bestDaySub(int percent);

  /// No description provided for @noStatsYet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz tamamlanan görev yok'**
  String get noStatsYet;

  /// No description provided for @streakBadge.
  ///
  /// In tr, this message translates to:
  /// **'{n} Günlük Seri'**
  String streakBadge(int n);

  /// No description provided for @categoryStats.
  ///
  /// In tr, this message translates to:
  /// **'{done}/{total} görev ({percent}%)'**
  String categoryStats(int done, int total, int percent);

  /// No description provided for @noUpcomingTasks.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşan görev bulunmuyor.'**
  String get noUpcomingTasks;

  /// No description provided for @requiredField.
  ///
  /// In tr, this message translates to:
  /// **'Bu alan zorunludur'**
  String get requiredField;

  /// No description provided for @invalidEmail.
  ///
  /// In tr, this message translates to:
  /// **'Geçerli bir e-posta adresi girin'**
  String get invalidEmail;

  /// No description provided for @passwordTooShort.
  ///
  /// In tr, this message translates to:
  /// **'Şifre en az {min} karakter olmalı'**
  String passwordTooShort(int min);

  /// No description provided for @termsRequired.
  ///
  /// In tr, this message translates to:
  /// **'Devam etmek için koşulları kabul edin'**
  String get termsRequired;

  /// No description provided for @invalidCredentials.
  ///
  /// In tr, this message translates to:
  /// **'E-posta veya şifre hatalı'**
  String get invalidCredentials;

  /// No description provided for @emailInUse.
  ///
  /// In tr, this message translates to:
  /// **'Bu e-posta adresi zaten kayıtlı'**
  String get emailInUse;

  /// No description provided for @endBeforeStart.
  ///
  /// In tr, this message translates to:
  /// **'Bitiş saati başlangıçtan sonra olmalı'**
  String get endBeforeStart;

  /// No description provided for @genericError.
  ///
  /// In tr, this message translates to:
  /// **'Bir sorun oluştu, tekrar deneyin'**
  String get genericError;

  /// No description provided for @retryBtn.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar Dene'**
  String get retryBtn;

  /// No description provided for @togglePasswordVisibility.
  ///
  /// In tr, this message translates to:
  /// **'Şifreyi göster veya gizle'**
  String get togglePasswordVisibility;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
