class Result<V, E> {
  final V? _value;
  final E? _error;

  Result._(this._value, this._error);

  Result.success(V value)
      : _value = value,
        _error = null;

  Result.error(E error)
      : _value = null,
        _error = error;

  V get value => _value!;
  E get error => _error!;

  bool get isSuccess => _value != null;
  bool get hasError => _error != null;

  void fold({
    required void Function(V value) onSuccess,
    required void Function(E error) onError,
  }) {
    if (isSuccess) {
      onSuccess(value);
    } else {
      onError(error);
    }
  }

  @override
  String toString() {
    if (isSuccess) {
      return 'Success(value = $value)';
    } else {
      return 'Erro(massage = $error)';
    }
  }
}
