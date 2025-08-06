import 'package:mrd_flutter_framworks/constant/DriverRole.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import '../constant/MTAEventConstans.dart';

/// 账户埋点工具类
/// 用于记录和上报账户相关的埋点事件与页面访问事件，
/// 自动根据当前司机角色添加不同前缀，便于区分埋点来源。
class AccountTrackUtils {
  /// 私有构造函数，禁止实例化
  AccountTrackUtils._();

  /// 埋点参数 key：团队名称
  static const carrier_team_name = 'carrier_team_name';

  /// 埋点参数 key：承运商名称
  static const carrier_name = 'carrier_name';


  /// 埋点参数 key：承运商编码
  static const carrier_code = 'carrier_code';


  /// 通用事件埋点
  /// [trackEventKey] 事件关键字
  /// [args]           事件参数，可选，自动添加团队名称
  /// [pageName]       页面名称，可选
  static void track(String trackEventKey, int driverType, {Map<String, dynamic>? args, String? pageName}) {
    String eventId = _generateEventId(trackEventKey, driverType); // 生成带有角色前缀的事件ID
    args ??= {};
    // 自营司机添加车队名称
    if (driverType == DriverRole.jdDriver.value) {
      // 添加车队名称数据
      args[carrier_team_name] = CommonChannel.carrierTeamName;
    } else if (driverType == DriverRole.thirdPartyDriver.value) {
      args[carrier_name] = CommonChannel.carrierName;
      args[carrier_code] = CommonChannel.carrierCode;
    }
    CommonChannel.track(eventId, pageName: pageName, args: args); // 调用通用埋点方法
  }

  /// 页面访问埋点
  /// [pageName]   页面名称
  /// [arguments]  事件参数，可选，自动添加团队名称
  static void trackPage(String pageName,  int driverType, {Map<String, dynamic>? args}) {
    String eventPage = _generateEventId(pageName, driverType); // 生成带有角色前缀的事件ID（此处变量有误，需与track方法保持一致，建议修正）
    args ??= {};
    // 自营司机添加车队名称
    if (driverType == DriverRole.jdDriver.value) {
      // 添加车队名称数据
      args[carrier_team_name] = CommonChannel.carrierTeamName;
    } else if (driverType == DriverRole.thirdPartyDriver.value) {
      args[carrier_name] = CommonChannel.carrierName;
      args[carrier_code] = CommonChannel.carrierCode;
    }
    CommonChannel.trackBeginPage(eventPage, arguments: args); // 调用页面访问埋点方法（此处变量 args 未定义，建议修正）
  }

  /// 生成带有角色前缀的事件ID
  /// 根据当前司机角色自动拼接不同埋点前缀
  static String _generateEventId(String trackEventKey, int driverType) {
    String prefix = '';
    if (driverType == DriverRole.jdDriver.value) {
      // 自营司机
      prefix = MTAEventConstants.accountJdDriver;
    } else if (driverType == DriverRole.thirdPartyDriver.value) {
      // 第三方司机
      prefix = MTAEventConstants.accountThirdDriver;
    } else if (driverType == DriverRole.individualDriver.value) {
      // 个体司机
      prefix = MTAEventConstants.accountIndividualDriver;
    } else {
      // 游客
      prefix = MTAEventConstants.accountNone;
    }

    return prefix + trackEventKey;
  }


}
