extension IntExtension on int? {
  int safe({int defaultValue = 0}) {
    return this ?? defaultValue;
  }

  DateTime? dateTime() {
    if (this != null) {
      return DateTime.fromMillisecondsSinceEpoch(this!);
    }
    return null;
  }
}

extension DoubleExtension on double? {
  double safe({double defaultVale = 0.0}) {
    return this ?? defaultVale;
  }
}

extension StringExtension on String? {
  String safe({String defaultVale = ''}) {
    return this ?? defaultVale;
  }
}
