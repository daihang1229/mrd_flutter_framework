
extension IntExtension on int?{

  int nullSafe({int defaultValue = 0}){
    return this ?? defaultValue;
  }
}

extension DoubleExtension on double?{
  double nullSafe({double defaultVale = 0.0}){
    return this ?? defaultVale;
  }
}

extension StringExtension on String?{
  String nullSafe({String defaultVale = ''}){
    return this ?? defaultVale;
  }
}

