
typedef LetFunction = void Function(dynamic it);

extension NullSafe on Object{

  void let(LetFunction function){
    function(this);
  }
}