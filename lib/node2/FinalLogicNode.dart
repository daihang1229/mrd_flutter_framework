import 'package:mrd_flutter_framworks/node2/ILogicNode.dart';
import 'package:mrd_flutter_framworks/node2/INode.dart';
import 'package:mrd_flutter_framworks/node2/response.dart';

///
/// 最终逻辑节点
///
class FinalLogicNode extends ILogicNode {
  FinalLogicNode() : super("final");

  /// 直接返回即可, 不需要做任何处理
  /// 把结果赋予空值
  @override
  Future<Response> work(IChain chain) {
    return Future(() => Response(true, {}));
  }
}
