typedef Trans<S, T> = T Function(S s);

List<T> parseList<S, T>(List<S> list, Trans<S, T> trans) {
  final length = list.length;
  List<T> target = [];
  for (int i = 0; i < length; i++) {
    target.add(trans.call(list[i]));
  }
  return target;
}
