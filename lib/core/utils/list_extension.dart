extension NullOrEmptyExtension<T> on List<T>? {
  bool get isNullOrEmpty {
    return this == null || this!.isEmpty;
  }
}

extension ListExtentions<T> on List<T> {
  String toCommaSeparated() => join(',');
}
