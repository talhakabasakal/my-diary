import 'package:benim_gunlugum/core/result.dart';
import 'package:benim_gunlugum/features/auth/data/data_sources/in_memory_auth_data_source.dart';
import 'package:benim_gunlugum/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:benim_gunlugum/features/auth/domain/entities/auth_exception.dart';
import 'package:benim_gunlugum/features/auth/domain/entities/auth_user.dart';
import 'package:benim_gunlugum/features/auth/domain/use_cases/send_password_reset.dart';
import 'package:benim_gunlugum/features/auth/domain/use_cases/sign_in.dart';
import 'package:benim_gunlugum/features/auth/domain/use_cases/sign_out.dart';
import 'package:benim_gunlugum/features/auth/domain/use_cases/sign_up.dart';
import 'package:benim_gunlugum/features/auth/domain/use_cases/update_profile.dart';
import 'package:benim_gunlugum/features/auth/domain/use_cases/watch_user.dart';
import 'package:benim_gunlugum/features/auth/presentation/view_models/auth_view_model.dart';
import 'package:benim_gunlugum/features/auth/presentation/view_models/session_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

Matcher failsWith(AuthError error) => isA<Failure<Object?>>().having(
  (failure) => (failure.exception as AuthException).error,
  'error',
  error,
);

void main() {
  late AuthRepositoryImpl repository;
  late AuthViewModel viewModel;

  setUp(() {
    repository = AuthRepositoryImpl(InMemoryAuthDataSource());
    viewModel = AuthViewModel(
      signIn: SignIn(repository),
      signUp: SignUp(repository),
      sendPasswordReset: SendPasswordReset(repository),
    );
  });

  Future<Result<AuthUser>> signUp([String email = 'ada@example.com']) =>
      viewModel.signUp(name: ' Ada ', email: email, password: 'gizli123');

  test('kayıt oturumu açar, çıkış kapatır', () async {
    final session = SessionViewModel(watchUser: WatchUser(repository));
    await pumpEventQueue();
    expect(session.isSignedIn, isFalse);

    expect((await signUp() as Success<AuthUser>).value.name, 'Ada');
    await pumpEventQueue();
    expect(session.isSignedIn, isTrue);

    await SignOut(repository)();
    await pumpEventQueue();
    expect(session.isSignedIn, isFalse);
  });

  test('yanlış şifre ve tekrar eden e-posta reddedilir', () async {
    await signUp();
    expect(await signUp('ADA@example.com'), failsWith(AuthError.emailInUse));
    expect(
      await viewModel.signIn(
        email: 'ada@example.com',
        password: 'yanlış',
        rememberMe: true,
      ),
      failsWith(AuthError.invalidCredentials),
    );
    expect(viewModel.isSubmitting, isFalse);
  });

  test('e-posta değişince yeni adresle giriş yapılır', () async {
    await signUp();
    await UpdateProfile(repository)(name: 'Ada L', email: 'yeni@example.com');
    final result = await viewModel.signIn(
      email: ' yeni@example.com ',
      password: 'gizli123',
      rememberMe: false,
    );
    expect((result as Success<AuthUser>).value.name, 'Ada L');
  });

  test('oturum yokken profil güncellenemez', () async {
    expect(
      await UpdateProfile(repository)(name: 'A', email: 'a@example.com'),
      failsWith(AuthError.signedOut),
    );
  });

  test('şifre sıfırlama e-postayı onay için saklar', () async {
    await viewModel.sendPasswordReset(' ada@example.com ');
    expect(viewModel.resetEmail, 'ada@example.com');
  });
}
