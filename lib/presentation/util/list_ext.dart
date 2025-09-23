extension ListExt<T> on List<T> {
  List<T> repeat(int count) {
    final result = <T>[];

    for (int i = 0; i < count; i++) {
      result.addAll(this);
    }

    return result;
  }
}
