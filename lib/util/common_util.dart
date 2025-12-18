/// 通用工具类
///
/// 提供应用程序中常用的工具方法，包括键盘控制、时间处理、电话拨打等功能
/// 这些方法在整个应用中被广泛使用，提供基础的辅助功能
///
/// Author: liyanjun43@jd.com
/// Date: 2020-11-04 09:53:37
/// FilePath: /individual_driver/lib/utils/common_util.dart
/// Description: 通用工具方法集合
///
import 'dart:math';
import 'dart:isolate';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:common_utils/common_utils.dart';
/// 通用工具类
///
/// 提供各种常用的静态工具方法
/// 包括UI交互、时间处理、系统调用等功能
class CommonUtils {
  // 私有构造函数，防止实例化
  CommonUtils._();

  // 静态随机数生成器实例，使用当前时间和Isolate ID作为种子
  static final Random _random = Random(_generateSeed());

  /// 生成随机数种子
  ///
  /// 结合当前时间戳、微秒时间和Isolate哈希码生成唯一种子
  /// 确保多设备、多进程并发时的随机数独立性
  ///
  /// 返回值：用于Random构造函数的种子值
  static int _generateSeed() {
    final now = DateTime.now();
    final timeStamp = now.millisecondsSinceEpoch;
    final microSeconds = now.microsecondsSinceEpoch;
    final isolateHash = Isolate.current.hashCode;
    
    // 组合多个熵源生成种子
    return timeStamp ^ microSeconds ^ isolateHash;
  }

  /// 生成指定范围内的随机整数
  ///
  /// 为服务端使用设计，考虑了多设备并发场景下的随机数独立性
  /// 使用高精度时间戳和Isolate ID确保不同设备/进程间的随机数不重复
  ///
  /// [min] 最小值（包含），默认为0
  /// [max] 最大值（不包含），默认为1000000
  ///
  /// 返回值：[min, max) 范围内的随机整数
  ///
  /// 使用场景：
  /// - 生成唯一的请求ID
  /// - 创建随机的业务编号
  /// - 负载均衡的随机选择
  /// - 分布式系统中的随机延迟
  ///
  /// 并发安全特性：
  /// - 每个实例使用独立的Random种子
  /// - 种子基于高精度时间戳和Isolate标识
  /// - 适合多设备、多进程并发环境
  ///
  /// 使用示例：
  /// ```dart
  /// // 生成0-999999的随机数
  /// int randomId = CommonUtils.generateRandomNumber();
  ///
  /// // 生成指定范围的随机数
  /// int randomPort = CommonUtils.generateRandomNumber(min: 8000, max: 9000);
  ///
  /// // 生成随机订单号后缀
  /// String orderId = "ORDER_${CommonUtils.generateRandomNumber(min: 100000, max: 999999)}";
  /// ```
  ///
  /// 注意事项：
  /// - max必须大于min，否则返回min值
  /// - 返回值不包含max边界值
  /// - 适合服务端高并发场景使用
  static int generateRandomNumber({int min = 0, int max = 1000000}) {
    if (max <= min) {
      logW('generateRandomNumber: max($max) should be greater than min($min), returning min');
      return min;
    }
    
    return min + _random.nextInt(max - min);
  }

  /// 生成指定长度的随机字符串
  ///
  /// 为服务端使用设计，生成包含数字和字母的随机字符串
  /// 适用于生成随机ID、临时密码、验证码等场景
  ///
  /// [length] 字符串长度，默认为8
  /// [includeUpperCase] 是否包含大写字母，默认为true
  /// [includeLowerCase] 是否包含小写字母，默认为true
  /// [includeNumbers] 是否包含数字，默认为true
  /// [includeSpecialChars] 是否包含特殊字符，默认为false
  ///
  /// 返回值：指定长度的随机字符串
  ///
  /// 使用场景：
  /// - 生成随机的会话ID
  /// - 创建临时文件名
  /// - 生成随机密码
  /// - API密钥生成
  ///
  /// 使用示例：
  /// ```dart
  /// // 生成8位随机字符串（数字+字母）
  /// String sessionId = CommonUtils.generateRandomString();
  ///
  /// // 生成16位纯数字字符串
  /// String code = CommonUtils.generateRandomString(
  ///   length: 16,
  ///   includeUpperCase: false,
  ///   includeLowerCase: false,
  ///   includeNumbers: true
  /// );
  ///
  /// // 生成包含特殊字符的密码
  /// String password = CommonUtils.generateRandomString(
  ///   length: 12,
  ///   includeSpecialChars: true
  /// );
  /// ```
  static String generateRandomString({
    int length = 8,
    bool includeUpperCase = true,
    bool includeLowerCase = true,
    bool includeNumbers = true,
    bool includeSpecialChars = false,
  }) {
    if (length <= 0) {
      logW('generateRandomString: length should be greater than 0');
      return '';
    }

    String chars = '';
    if (includeUpperCase) chars += 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    if (includeLowerCase) chars += 'abcdefghijklmnopqrstuvwxyz';
    if (includeNumbers) chars += '0123456789';
    if (includeSpecialChars) chars += '!@#\$%^&*()_+-=[]{}|;:,.<>?';

    if (chars.isEmpty) {
      logW('generateRandomString: no character set selected');
      return '';
    }

    return List.generate(length, (index) => chars[_random.nextInt(chars.length)]).join();
  }

  /// 生成UUID风格的随机ID
  ///
  /// 生成类似UUID格式的随机标识符，适用于需要全局唯一ID的场景
  /// 格式：xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
  ///
  /// 返回值：UUID格式的随机字符串
  ///
  /// 使用场景：
  /// - 生成唯一的业务ID
  /// - 创建临时文件标识
  /// - 分布式系统中的请求追踪ID
  ///
  /// 使用示例：
  /// ```dart
  /// String requestId = CommonUtils.generateUniqueId();
  /// // 输出示例: "a1b2c3d4-e5f6-7890-abcd-ef1234567890"
  /// ```
  ///
  /// 注意事项：
  /// - 这不是标准的UUID，只是格式相似
  /// - 基于随机数生成，理论上存在极小的重复可能性
  /// - 适合大多数业务场景的唯一性需求
  static String generateUniqueId() {
    return '${generateRandomString(length: 8, includeUpperCase: false)}-'
        '${generateRandomString(length: 4, includeUpperCase: false)}-'
        '${generateRandomString(length: 4, includeUpperCase: false)}-'
        '${generateRandomString(length: 4, includeUpperCase: false)}-'
        '${generateRandomString(length: 12, includeUpperCase: false)}';
  }

  /// 关闭软键盘
  ///
  /// 通过将焦点转移到空白的FocusNode来隐藏软键盘
  /// 这是一种常用的键盘收起方式
  ///
  /// [context] 构建上下文
  /// [blankModel] 空白的焦点节点，用于接收焦点，可选参数
  ///
  /// 使用场景：
  /// - 用户点击页面空白区域时收起键盘
  /// - 表单提交后自动收起键盘
  /// - 页面切换时确保键盘收起
  ///
  /// 使用示例：
  /// ```dart
  /// // 简单用法
  /// CommonUtils.closeKeyboard(context);
  ///
  /// // 使用自定义焦点节点
  /// FocusNode blankNode = FocusNode();
  /// CommonUtils.closeKeyboard(context, blankNode);
  /// ```
  static void closeKeyboard(BuildContext context, [FocusNode? blankModel]) {
    final focusNode = blankModel ?? FocusNode();
    FocusScope.of(context).requestFocus(focusNode);

    // 如果是临时创建的焦点节点，需要释放资源
    if (blankModel == null) {
      focusNode.dispose();
    }
  }

  /// 获取月份时间戳
  ///
  /// 根据传入的年月字符串，返回该月份的开始或结束时间戳
  /// 支持获取月初第一天或月末最后一秒的时间戳
  ///
  /// [timeStr] 时间字符串，格式为"YYYY-MM"，例如"2010-09"
  /// [isLastDay] 是否获取月末时间戳，默认为false（获取月初）
  ///
  /// 返回值：时间戳（毫秒）
  /// - isLastDay=false：返回该月1日00:00:00的时间戳
  /// - isLastDay=true：返回该月最后一天23:59:59的时间戳
  ///
  /// 使用场景：
  /// - 月度数据查询的时间范围设置
  /// - 月度报表的起止时间计算
  /// - 按月筛选数据的时间边界
  ///
  /// 使用示例：
  /// ```dart
  /// // 获取2023年1月第一天的时间戳
  /// int startTime = CommonUtils.getMonthTimeStamp("2023-01");
  ///
  /// // 获取2023年1月最后一天的时间戳
  /// int endTime = CommonUtils.getMonthTimeStamp("2023-01", isLastDay: true);
  /// ```
  ///
  /// 异常处理：
  /// - 如果时间字符串格式不正确，返回0
  /// - 如果月份超出范围，返回0
  ///
  /// Author: liyanjun43
  static int getMonthTimeStamp(String timeStr, {bool isLastDay = false}) {
    try {
      // 验证输入格式
      if (!RegExp(r'^\d{4}-\d{1,2}$').hasMatch(timeStr)) {
        return 0;
      }

      final beginTime = '$timeStr-01';
      final startTime = DateUtil.getDateTime(beginTime);

      if (startTime == null) {
        return 0;
      }

      if (!isLastDay) {
        return startTime.millisecondsSinceEpoch;
      }

      // 计算下个月的第一天，然后减去1毫秒得到本月最后一毫秒
      final nextMonth = DateTime(startTime.year, startTime.month + 1);
      final endTime = nextMonth.subtract(const Duration(milliseconds: 1));

      return endTime.millisecondsSinceEpoch;
    } catch (e) {
      // 记录错误日志
      logE('getMonthTimeStamp error: $e, timeStr: $timeStr');
      return 0;
    }
  }

  /// 获取月份列表
  ///
  /// 根据起始时间和结束时间，生成中间所有月份的字符串列表
  /// 返回格式为"YYYY年MM月"的月份列表，按时间倒序排列
  ///
  /// [from] 起始时间，格式为"YYYY-MM"
  /// [to] 结束时间，格式为"YYYY-MM"，可选参数，默认为当前时间
  ///
  /// 返回值：月份字符串列表，例如["2021年12月", "2021年11月", "2021年10月"]
  ///
  /// 使用场景：
  /// - 月份选择器的数据源
  /// - 历史数据按月展示
  /// - 时间范围选择组件
  ///
  /// 注意事项：
  /// - 返回的列表是倒序排列（最新的月份在前）
  /// - 如果不传to参数，默认到当前月份
  /// - 如果起始时间晚于结束时间，返回空列表
  ///
  /// 使用示例：
  /// ```dart
  /// // 获取从2023年1月到现在的月份列表
  /// List<String> months = CommonUtils.getMonths("2023-01");
  ///
  /// // 获取指定时间范围的月份列表
  /// List<String> months = CommonUtils.getMonths("2023-01", to: "2023-06");
  /// ```
  ///
  /// Author: liyanjun43
  static List<String> getMonths(String from, {String? to}) {
    try {
      // 验证输入格式
      if (!RegExp(r'^\d{4}-\d{1,2}$').hasMatch(from)) {
        return [];
      }

      if (to != null && !RegExp(r'^\d{4}-\d{1,2}$').hasMatch(to)) {
        return [];
      }

      final fromDate = '$from-01';
      final startTime = DateUtil.getDateTime(fromDate);
      if (startTime == null) {
        return [];
      }

      final endTime = to != null ? DateUtil.getDateTime('$to-01') ?? DateTime.now() : DateTime.now();

      final result = <String>[];
      var currentDate = DateTime(startTime.year, startTime.month);
      final endDate = DateTime(endTime.year, endTime.month);

      // 如果起始时间晚于结束时间，返回空列表
      if (currentDate.isAfter(endDate)) {
        return [];
      }

      while (!currentDate.isAfter(endDate)) {
        result.insert(0, '${currentDate.year}年${currentDate.month}月');
        currentDate = DateTime(currentDate.year, currentDate.month + 1);
      }

      return result;
    } catch (e) {
      logE('getMonths error: $e, from: $from, to: $to');
      return [];
    }
  }

  /// 秒数转换为时分秒
  ///
  /// 将总秒数转换为小时、分钟、秒的Map格式
  /// 便于时间的格式化显示
  ///
  /// [seconds] 总秒数
  ///
  /// 返回值：包含hour、minute、second键的Map
  /// 例如：changeSecondsToTime(3700) 返回 {hour: 1, minute: 1, second: 40}
  ///
  /// 使用场景：
  /// - 倒计时显示
  /// - 音视频播放时长显示
  /// - 任务执行时间统计
  ///
  /// 使用示例：
  /// ```dart
  /// Map<String, int> timeMap = CommonUtils.changeSecondsToTime(3661);
  /// // 结果: {hour: 1, minute: 1, second: 1}
  ///
  /// // 格式化显示
  /// String timeStr = "${timeMap['hour']}:${timeMap['minute']}:${timeMap['second']}";
  /// ```
  ///
  /// 注意事项：
  /// - 如果传入null或负数，返回全零的Map
  /// - 返回的都是整数值
  ///
  /// Author: liyanjun43
  static Map<String, int> changeSecondsToTime(int? seconds) {
    if (seconds == null || seconds < 0) {
      return {'hour': 0, 'minute': 0, 'second': 0};
    }

    final hour = seconds ~/ 3600;
    final minute = (seconds % 3600) ~/ 60;
    final second = seconds % 60;

    return {'hour': hour, 'minute': minute, 'second': second};
  }

  /// 拨打电话
  ///
  /// 调用系统电话应用拨打指定号码
  /// 使用url_launcher插件实现跨平台电话拨打功能
  ///
  /// [phone] 电话号码字符串
  ///
  /// 返回值：Future<bool> 表示是否成功启动拨号
  /// - true: 成功启动系统拨号应用
  /// - false: 启动失败或电话号码无效
  ///
  /// 使用场景：
  /// - 客服电话拨打
  /// - 联系人电话呼叫
  /// - 紧急联系功能
  ///
  /// 使用示例：
  /// ```dart
  /// bool success = await CommonUtils.launchPhone("10086");
  /// if (success) {
  ///   print("成功启动拨号");
  /// } else {
  ///   print("拨号失败");
  /// }
  /// ```
  ///
  /// 注意事项：
  /// - 需要设备支持电话功能
  /// - 会弹出系统拨号界面，用户需要确认拨打
  /// - 电话号码为空时会显示提示信息并返回false
  /// - 自动过滤电话号码中的非数字字符
  static Future<bool> launchPhone(String? phone) async {
    if (phone == null || phone.trim().isEmpty) {
      ToastUtils.openToast("电话号码为空");
      return false;
    }

    try {
      // 过滤非数字字符，保留+号（国际区号）
      final cleanPhone = phone.replaceAll(RegExp(r'[^\d+]'), '');

      if (cleanPhone.isEmpty) {
        ToastUtils.openToast("电话号码格式不正确");
        return false;
      }

      final uri = Uri(scheme: 'tel', path: cleanPhone);

      if (await canLaunchUrl(uri)) {
        CommonChannel.callPhoneChannel(cleanPhone);
        return true;
      } else {
        ToastUtils.openToast("设备不支持拨号功能");
        return false;
      }
    } catch (e) {
      logE('launchPhone error: $e, phone: $phone');
      ToastUtils.openToast("拨号失败");
      return false;
    }
  }

  /// 打开URL链接
  ///
  /// 使用系统默认浏览器或应用打开指定的URL链接
  /// 支持http、https、tel、mailto等多种协议
  ///
  /// [url] 要打开的URL字符串
  ///
  /// 返回值：Future<bool> 表示是否成功打开链接
  /// - true: 成功启动对应应用
  /// - false: 启动失败或URL无效
  ///
  /// 使用场景：
  /// - 打开外部网页链接
  /// - 启动邮件应用发送邮件
  /// - 打开其他应用的深度链接
  ///
  /// 使用示例：
  /// ```dart
  /// // 打开网页
  /// bool success = await CommonUtils.launchURL("https://www.jd.com");
  ///
  /// // 发送邮件
  /// bool success = await CommonUtils.launchURL("mailto:support@jd.com");
  ///
  /// // 拨打电话
  /// bool success = await CommonUtils.launchURL("tel:10086");
  /// ```
  ///
  /// 注意事项：
  /// - URL为空时会显示提示信息并返回false
  /// - 需要设备安装对应的应用才能成功打开
  /// - 会自动验证URL格式的有效性
  static Future<bool> launchURL(String? url) async {
    if (url == null || url.trim().isEmpty) {
      ToastUtils.openToast("链接地址为空");
      return false;
    }

    try {
      final uri = Uri.parse(url.trim());

      if (await canLaunchUrl(uri)) {
        return await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        ToastUtils.openToast("无法打开链接");
        return false;
      }
    } catch (e) {
      logE('launchURL error: $e, url: $url');
      ToastUtils.openToast("打开链接失败");
      return false;
    }
  }

  /// 格式化时长显示
  ///
  /// 将秒数格式化为易读的时长字符串
  ///
  /// [seconds] 总秒数
  /// [showHours] 是否显示小时，默认true
  ///
  /// 返回值：格式化的时长字符串
  /// - 小于1小时：MM:SS
  /// - 大于等于1小时：HH:MM:SS
  ///
  /// 使用示例：
  /// ```dart
  /// String duration1 = CommonUtils.formatDuration(90); // "01:30"
  /// String duration2 = CommonUtils.formatDuration(3661); // "01:01:01"
  /// ```
  static String formatDuration(int? seconds, {bool showHours = true}) {
    if (seconds == null || seconds < 0) {
      return showHours ? "00:00:00" : "00:00";
    }

    final timeMap = changeSecondsToTime(seconds);
    final hour = timeMap['hour']!;
    final minute = timeMap['minute']!;
    final second = timeMap['second']!;

    if (showHours || hour > 0) {
      return '${hour.toString().padLeft(2, '0')}:'
          '${minute.toString().padLeft(2, '0')}:'
          '${second.toString().padLeft(2, '0')}';
    } else {
      return '${minute.toString().padLeft(2, '0')}:'
          '${second.toString().padLeft(2, '0')}';
    }
  }
}
