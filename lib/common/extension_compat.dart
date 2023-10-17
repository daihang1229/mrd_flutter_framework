part of jd.mrd_flutter_frameworks;

/// Author: hele40
/// Date: 2020/6/16
/// Description:extension_compat

extension IterableExtension on Iterable {
  void forEachIndex<E>(bool Function(E element, int index) f) {
    var i = -1;
    for (E element in this) {
      final isBreak = f(element, ++i);
      if (isBreak) {
        break;
      }
    }
  }
}
