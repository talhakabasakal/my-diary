import 'dart:async';

sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  const Success(this.value);

  final T value;
}

final class Failure<T> extends Result<T> {
  const Failure(this.exception);

  final Exception exception;
}

Future<Result<T>> guard<T>(Future<T> Function() action) async {
  try {
    return Success(await action());
  } on Exception catch (e) {
    return Failure(e);
  }
}

extension ResultStream<S> on Stream<S> {
  Stream<Result<T>> toResults<T>(T Function(S value) convert) => transform(
    StreamTransformer.fromHandlers(
      handleData: (value, sink) => sink.add(Success(convert(value))),
      handleError: (error, stackTrace, sink) => error is Exception
          ? sink.add(Failure(error))
          : sink.addError(error, stackTrace),
    ),
  );
}
