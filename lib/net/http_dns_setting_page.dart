import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

/// HttpDNS设置页面
/// 这个类是对SettingPage的一个包装，专门用于HttpDNS设置
/// 总开关开启的情况下，子项开关可以自行控制
/// 总开关关闭的情况下，子项开关全部关闭且不可编辑
class HttpDnsSettingPage extends StatefulWidget {
  const HttpDnsSettingPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HttpDnsSettingPageState();
  }
}

class _HttpDnsSettingPageState extends SafeState<HttpDnsSettingPage> {
  static const String rootEnableKey = "httpDnsRootEnable";

  static const String apiEnableKey = "httpDnsApiEnable";

  static const String pemEnableKey = "httpDnsPemEnable";

  static const String picEnableKey = "httpDnsPicEnable";

  /// HttpDns总开关
  bool _httpDnsRootEnable = false;

  /// HttpDNS网络请求
  bool _httpDnsApiEnable = false;

  /// HttpDNS网络验证开关
  bool _httpDnsPemEnable = false;

  /// HttpDNS图片加载开关
  bool _httpDnsPicEnable = false;

  /// HttpDNS是否递归获取CDN域名IP开关
  bool _httpDnsRecurseEnable = false;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    _httpDnsRootEnable = await CommonChannel.getLocalHttpDnsConfig(rootEnableKey);
    if (_httpDnsRootEnable == false) {
      _httpDnsApiEnable = false;
      _httpDnsPemEnable = false;
      _httpDnsPicEnable = false;
      safeSetState(() {});
    }
    _httpDnsApiEnable = await CommonChannel.getLocalHttpDnsConfig(apiEnableKey);
    _httpDnsPemEnable = await CommonChannel.getLocalHttpDnsConfig(pemEnableKey);
    _httpDnsPicEnable = await CommonChannel.getLocalHttpDnsConfig(picEnableKey);
    safeSetState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      appBar: AppBar(
        backgroundColor: const Color(0xffff483d),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Colors.white),
          onPressed: () => _getOnBack(),
        ),
        title: const Text(
          '网络设置',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HttpDNS总开关
            _buildSwitchCard(
              'HttpDNS总开关',
              _httpDnsRootEnable,
              true,
              (value) {
                updateLocalHttpDnsConfig(rootEnableKey, value);
                safeSetState(() {
                  _httpDnsRootEnable = value;
                });
              },
            ),

            // HttpDNS开关标题
            Padding(
              padding: const EdgeInsets.only(left: 16.0, top: 16.0, bottom: 8.0),
              child: Text(
                'HttpDNS明细开关',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black.withOpacity(0.7),
                ),
              ),
            ),

            // HttpDNS网络请求
            _buildSwitchCard(
              'HttpDNS网络请求',
              _httpDnsRootEnable ? _httpDnsApiEnable : false,
              _httpDnsRootEnable,
              (value) {
                updateLocalHttpDnsConfig(apiEnableKey, value);
                safeSetState(() {
                  _httpDnsApiEnable = value;
                });
              },
            ),

            // HttpDNS网络验证
            _buildSwitchCard(
              'HttpDNS网络验证',
              _httpDnsRootEnable ? _httpDnsPemEnable : false,
              _httpDnsRootEnable,
              (value) {
                updateLocalHttpDnsConfig(pemEnableKey, value);
                safeSetState(() {
                  _httpDnsPemEnable = value;
                });
              },
            ),

            // HttpDNS图片加载
            _buildSwitchCard(
              'HttpDNS图片加载',
              _httpDnsRootEnable ? _httpDnsPicEnable : false,
              _httpDnsRootEnable,
              (value) {
                updateLocalHttpDnsConfig(picEnableKey, value);
                safeSetState(() {
                  _httpDnsPicEnable = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  /// 构建开关卡片
  Widget _buildSwitchCard(String title, bool value, bool enableChanged, ValueChanged<bool>? onChanged) {
    // 根据传入的参数判断onChanged是否为空
    final effectiveOnChanged = enableChanged ? onChanged : null;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            Switch(
              value: value,
              onChanged: effectiveOnChanged,
              activeColor: Colors.white,
              activeTrackColor: const Color(0xFFFF4D4F),
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: Colors.grey.withOpacity(0.3),
            ),
          ],
        ),
      ),
    );
  }

  void _getOnBack() async {
    final navigatorState = Navigator.of(context);
    if (navigatorState.canPop()) {
      navigatorState.maybePop();
    } else {
      CommonChannel.onBackPress();
    }
  }

  void updateLocalHttpDnsConfig(String key, bool value) {
    CommonChannel.updateLocalHttpDnsConfig(key, value);
  }
}
