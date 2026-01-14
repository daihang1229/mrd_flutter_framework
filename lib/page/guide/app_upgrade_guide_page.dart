/// Author: zhangwanyu12
/// Date: 2026/01/05
/// Description: 应用更新引导页面，使用GetX搭建，包含二维码背景与下载按钮。

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks/page/guide/app_upgrade_guide_vm.dart';

/// 应用更新引导页面入口组件
class AppUpgradeGuidePage extends StatefulWidget {
  /// 创建应用更新引导页面的无状态构造
  const AppUpgradeGuidePage({super.key});

  /// 创建页面状态对象
  @override
  State<AppUpgradeGuidePage> createState() => _AppUpgradeGuidePageState();
}

/// 应用更新引导页面的状态
class _AppUpgradeGuidePageState extends State<AppUpgradeGuidePage> {
  /// 页面使用的视图模型实例
  late AppUpgradeGuideVM vm;

  /// 生命周期初始化，注册视图模型
  @override
  void initState() {
    // 调用父类初始化逻辑
    super.initState();
    // 注册视图模型到GetX依赖容器
    vm = Get.put(AppUpgradeGuideVM());
  }

  /// 生命周期销毁，释放视图模型
  @override
  void dispose() {
    // 从GetX容器中删除视图模型
    Get.delete<AppUpgradeGuideVM>();
    // 调用父类销毁逻辑
    super.dispose();
  }

  /// 构建页面主体
  /// [context] 当前构建上下文
  @override
  Widget build(BuildContext context) {
    // 使用GetBuilder监听视图模型状态变化
    return GetBuilder<AppUpgradeGuideVM>(
      // 通过builder返回最新的视图模型实例
      builder: (vm) {
        // 构建包含导航栏与主体的Scaffold
        return Scaffold(
          // 设置页面背景颜色
          backgroundColor: JDLColors.background,
          // 构建导航栏
          appBar: _buildAppBar(),
          // 构建主体内容
          body: _buildBody(),
        );
      },
    );
  }

  /// 构建页面导航栏
  PreferredSizeWidget _buildAppBar() {
    // 返回白色主题的通用导航栏
    return JDLAppBar(
      style: JDLAppBarStyles.white(),
      title: const Text('应用更新'),
    );
  }

  /// 构建页面主体内容
  Widget _buildBody() {
    // 使用Stack叠放背景与主体内容
    return Stack(
      children: [
        // 背景层
        _buildBg(),
        // 主内容层
        _buildPageContent(),
      ],
    );
  }

  /// 构建顶部背景图
  Widget _buildBg() {
    // 返回全宽背景图片
    return SizedBox(
      width: double.infinity,
      child: JPatImage.loadImageFromFileOrResource(
        'resources/bg_app_upgrade_top.png',
        package: 'mrd_flutter_framworks',
        fit: BoxFit.cover,
      ),
    );
  }

  /// 构建页面主内容区域
  Widget _buildPageContent() {
    // 使用列布局承载滚动内容与底部按钮
    return Column(
      children: [
        // 使下载内容可滚动以防溢出
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: _buildDownloadContent(),
          ),
        ),
        // 底部按钮区域
        _buildBottomButton(),
      ],
    );
  }

  /// 构建下载二维码与应用信息卡片
  Widget _buildDownloadContent() {
    // 外层容器提供边距
    return Container(
      margin: const EdgeInsets.only(top: 60.0, left: 16.0, right: 16.0, bottom: 90.0),
      // 内层容器提供背景与内边距
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 29.0, horizontal: 24.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        // 卡片主体内容
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 应用图标
            _buildAppIcon(),
            // 图标与名称间距
            const SizedBox(height: 10),
            // 应用名称
            _buildAppName(),
            // 名称与二维码间距
            const SizedBox(height: 20),
            // 下载二维码
            _buildQrImage(),
          ],
        ),
      ),
    );
  }

  /// 构建应用图标
  Widget _buildAppIcon() {
    // 加载应用图标资源
    return JPatImage.loadImageFromFileOrResource(
      vm.getAppIcon(),
      package: 'mrd_flutter_framworks',
      width: 72,
      height: 72,
    );
  }

  /// 构建应用名称文本
  Widget _buildAppName() {
    // 返回应用名称文本
    return Text(
      vm.getAppName(),
      style: const TextStyle(
        color: Color(0xFF23252B),
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  /// 构建应用下载二维码
  Widget _buildQrImage() {
    // 加载应用下载二维码
    return JPatImage.loadImageFromFileOrResource(
      vm.getQrImagePath(),
      package: 'mrd_flutter_framworks',
      width: 246,
      height: 246,
    );
  }

  /// 构建底部下载按钮区域
  Widget _buildBottomButton() {
    // 返回底部栏及下载按钮
    return JDLBottomBar(
      buttons: [
        JDLButton(
          style: JDLButtonStyles.primary(
            size: JDLButtonSize.largeExtra,
            text: '去下载',
          ),
          onPressed: vm.onDownloadTap,
        ),
      ],
    );
  }
}
