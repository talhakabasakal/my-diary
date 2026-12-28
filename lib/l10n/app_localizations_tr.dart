// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Benim Günlüğüm';

  @override
  String get navHome => 'Ana Sayfa';

  @override
  String get navCalendar => 'Takvim';

  @override
  String get navStats => 'İstatistik';

  @override
  String get navProfile => 'Profil';

  @override
  String get loginSubtitle =>
      'Günlük hedeflerine odaklan ve ilerlemeni takip et';

  @override
  String get emailLabel => 'E-posta';

  @override
  String get passwordLabel => 'Şifre';

  @override
  String get rememberMe => 'Beni Hatırla';

  @override
  String get forgotPassLink => 'Şifremi Unuttum?';

  @override
  String get loginBtn => 'Giriş Yap';

  @override
  String get noAccountPrompt => 'Hesabın yok mu?';

  @override
  String get registerLink => 'Kayıt Ol';

  @override
  String get registerHeadline => 'Yeni Hesap Oluştur';

  @override
  String get registerSubtitle => 'Benim Günlüğüm ile planlı yaşamaya başla';

  @override
  String get fullNameLabel => 'Ad Soyad';

  @override
  String get confirmPassLabel => 'Şifre Tekrar';

  @override
  String get termsText =>
      'Kullanım koşullarını ve gizlilik politikasını kabul ediyorum';

  @override
  String get registerBtn => 'Kayıt Ol';

  @override
  String get hasAccountPrompt => 'Zaten hesabın var mı?';

  @override
  String get loginLink => 'Giriş Yap';

  @override
  String get forgotHeadline => 'Şifre Sıfırlama';

  @override
  String get forgotSubtitle =>
      'Kayıtlı e-posta adresini gir, şifre sıfırlama bağlantısını hemen gönderelim.';

  @override
  String get sendResetBtn => 'Sıfırlama Bağlantısı Gönder';

  @override
  String get resetSentTitle => 'E-posta Gönderildi!';

  @override
  String resetSentDesc(String email) {
    return '$email adresine şifre sıfırlama bağlantısı iletildi.';
  }

  @override
  String get backToLoginBtn => 'Giriş Ekranına Dön';

  @override
  String get logoutBtn => 'Çıkış Yap';

  @override
  String snackWelcome(String name) {
    return 'Hoş geldin, $name!';
  }

  @override
  String snackRegistered(String name) {
    return 'Hesabın oluşturuldu, hoş geldin $name!';
  }

  @override
  String get snackResetSent => 'Şifre sıfırlama bağlantısı gönderildi';

  @override
  String get snackLogout => 'Oturum kapatıldı';

  @override
  String get snackPassMismatch => 'Şifreler eşleşmiyor';

  @override
  String get dailyProgress => 'Günlük İlerleme';

  @override
  String progressText(int total, String done) {
    return '$total görevden $done tamamlandı';
  }

  @override
  String get todaysTasks => 'Bugünün Görevleri';

  @override
  String remainingText(int n) {
    return '$n görev kaldı';
  }

  @override
  String get upcomingTasks => 'Yaklaşan Görevler';

  @override
  String get viewAll => 'Tümünü gör';

  @override
  String get fabNewTask => 'Yeni Görev';

  @override
  String get addTaskHeader => 'Görev Ekle';

  @override
  String get editTaskHeader => 'Görevi Düzenle';

  @override
  String get taskTitleLabel => 'Görev Başlığı *';

  @override
  String get taskTitlePlaceholder => 'örn. Haftalık sprint planını tamamla';

  @override
  String get taskDescLabel => 'Açıklama (İsteğe Bağlı)';

  @override
  String get taskDescPlaceholder => 'Notlar veya alt adımlar ekleyin...';

  @override
  String get dateLabel => 'Tarih';

  @override
  String get dayToday => 'Bugün';

  @override
  String get dayTomorrow => 'Yarın';

  @override
  String get startTimeLabel => 'Başlangıç';

  @override
  String get endTimeLabel => 'Bitiş';

  @override
  String get timeRangeLabel => 'Saat Aralığı';

  @override
  String get categoryLabel => 'Kategori';

  @override
  String get priorityLabel => 'Öncelik';

  @override
  String get prioLow => 'Düşük';

  @override
  String get prioMedium => 'Orta';

  @override
  String get prioHigh => 'Yüksek';

  @override
  String get reminderTitle => 'Hatırlatıcı';

  @override
  String get reminderSub => '15 dakika önce bildirim gönder';

  @override
  String get cancelBtn => 'İptal';

  @override
  String get saveTaskBtn => 'Görevi Kaydet';

  @override
  String get updateTaskBtn => 'Görevi Güncelle';

  @override
  String get allFilter => 'Tümü';

  @override
  String get catWork => 'İş';

  @override
  String get catPersonal => 'Kişisel';

  @override
  String get catHealth => 'Sağlık';

  @override
  String get catLearning => 'Eğitim';

  @override
  String get emptyFilter => 'Bu kategoride bugün görev bulunmuyor.';

  @override
  String get legendDone => '%100';

  @override
  String get legendPartial => 'Kısmi';

  @override
  String get selectedDayTasks => 'Seçili Günün Görevleri';

  @override
  String dayStats(int done, int pending) {
    return '$done tamamlandı · $pending bekliyor';
  }

  @override
  String get noDayTasks => 'Bu tarih için kayıtlı görev bulunmuyor.';

  @override
  String get completionRate => 'Tamamlama Oranı';

  @override
  String get bestDayLabel => 'En Verimli Gün';

  @override
  String get weeklyProgress => 'Haftalık İlerleme';

  @override
  String get weeklySub => 'Günlük tamamlanma yüzdesi';

  @override
  String get thisWeek => 'Bu Hafta';

  @override
  String get completedLabel => 'Tamamlanan';

  @override
  String get pendingLabel => 'Bekleyen';

  @override
  String get categoryBreakdown => 'Kategori Dağılımı';

  @override
  String get tasksUnit => 'görev';

  @override
  String get notifSection => 'Bildirim Tercihleri';

  @override
  String get dailyReminder => 'Günlük Hatırlatıcı';

  @override
  String get dailyReminderSub => 'Her sabah 08:30\'da planı hatırlat';

  @override
  String get eveningSummary => 'Akşam Özeti';

  @override
  String get eveningSummarySub => '21:00\'de gün sonu değerlendirmesi';

  @override
  String get appearanceSection => 'Görünüm ve Dil';

  @override
  String get darkThemeTitle => 'Karanlık Tema';

  @override
  String get darkThemeSub => 'Açık ve koyu görünüm arasında geç';

  @override
  String get languageTitle => 'Uygulama Dili';

  @override
  String get selectLangTitle => 'Uygulama Dili Seçin';

  @override
  String get editProfileTitle => 'Profil Bilgilerini Düzenle';

  @override
  String get saveProfileBtn => 'Kaydet';

  @override
  String get snackProfileUpdated => 'Profil bilgileri güncellendi';

  @override
  String get appVersionText => 'Sürüm 1.0';

  @override
  String get statusLabel => 'Durum';

  @override
  String get statusDone => 'Tamamlandı';

  @override
  String get statusPending => 'Devam Ediyor';

  @override
  String get markDoneBtn => 'Tamamlandı Olarak İşaretle';

  @override
  String get markUndoneBtn => 'Tamamlanmadı Olarak İşaretle';

  @override
  String get editBtn => 'Düzenle';

  @override
  String get deleteBtn => 'Sil';

  @override
  String get okBtn => 'Tamam';

  @override
  String get snackDone => 'Görev tamamlandı olarak işaretlendi';

  @override
  String get snackUndone => 'Görev tekrar aktif listeye alındı';

  @override
  String get snackSaved => 'Yeni görev başarıyla eklendi';

  @override
  String get snackUpdated => 'Görev güncellendi';

  @override
  String get snackDeleted => 'Görev silindi';

  @override
  String get snackLang => 'Dil Türkçe olarak ayarlandı';

  @override
  String get greetingMorning => 'Günaydın!';

  @override
  String get greetingAfternoon => 'İyi günler!';

  @override
  String get greetingEvening => 'İyi akşamlar!';

  @override
  String get longDatePattern => 'EEEE, d MMMM';

  @override
  String dateWithNote(String date, String note) {
    return '$date ($note)';
  }

  @override
  String vsLastWeek(String sign, int value) {
    return 'Geçen haftaya göre $sign%$value';
  }

  @override
  String get noLastWeekData => 'Geçen hafta için veri yok';

  @override
  String bestDaySub(int percent) {
    return '%$percent görev tamamlandı';
  }

  @override
  String get noStatsYet => 'Henüz tamamlanan görev yok';

  @override
  String streakBadge(int n) {
    return '$n Günlük Seri';
  }

  @override
  String categoryStats(int done, int total, int percent) {
    return '$done/$total görev ($percent%)';
  }

  @override
  String get noUpcomingTasks => 'Yaklaşan görev bulunmuyor.';

  @override
  String get requiredField => 'Bu alan zorunludur';

  @override
  String get invalidEmail => 'Geçerli bir e-posta adresi girin';

  @override
  String passwordTooShort(int min) {
    return 'Şifre en az $min karakter olmalı';
  }

  @override
  String get termsRequired => 'Devam etmek için koşulları kabul edin';

  @override
  String get invalidCredentials => 'E-posta veya şifre hatalı';

  @override
  String get emailInUse => 'Bu e-posta adresi zaten kayıtlı';

  @override
  String get endBeforeStart => 'Bitiş saati başlangıçtan sonra olmalı';

  @override
  String get genericError => 'Bir sorun oluştu, tekrar deneyin';

  @override
  String get retryBtn => 'Tekrar Dene';

  @override
  String get togglePasswordVisibility => 'Şifreyi göster veya gizle';
}
