///
/// Author: liyanjun43@jd.com
/// Date: 2021-08-18 18:30:49
/// FilePath: /mrd_flutter_framworks/lib/extention/asperct_raio_image.dart
/// Description: 宽高比图片组件
///
/// 提供一个可以获取图片宽高比的组件，支持网络图片、文件图片、资源图片和内存图片
/// 可用于需要根据图片实际宽高比例进行布局的场景
///
library;

import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// 网络/资源图片构建器函数类型
///
/// 用于构建网络图片或资源图片的Widget
///
/// 参数:
/// - context: BuildContext 构建上下文
/// - snapshot: AsyncSnapshot<T> 图片加载的异步快照
/// - url: String 图片URL或资源路径
typedef AsyncImageWidgetBuilder<T> = Widget Function(
    BuildContext context, AsyncSnapshot<T> snapshot, String url);

/// 文件图片构建器函数类型
///
/// 用于构建文件图片的Widget
///
/// 参数:
/// - context: BuildContext 构建上下文
/// - snapshot: AsyncSnapshot<T> 图片加载的异步快照
/// - file: File 图片文件
typedef AsyncImageFileWidgetBuilder<T> = Widget Function(
    BuildContext context, AsyncSnapshot<T> snapshot, File file);

/// 内存图片构建器函数类型
///
/// 用于构建内存图片的Widget
///
/// 参数:
/// - context: BuildContext 构建上下文
/// - snapshot: AsyncSnapshot<T> 图片加载的异步快照
/// - bytes: Uint8List 图片字节数据
typedef AsyncImageMemoryWidgetBuilder<T> = Widget Function(
    BuildContext context, AsyncSnapshot<T> snapshot, Uint8List bytes);

/// 图片类型枚举
///
/// 定义支持的图片来源类型
enum AsperctRaioImageType {
  /// 网络图片
  NETWORK,

  /// 文件图片
  FILE,

  /// 资源图片
  ASSET,

  /// 内存图片
  MEMORY
}

/// AsperctRaioImage - 宽高比图片组件
///
/// 用于加载并获取图片的宽高比信息，支持网络图片、文件图片、资源图片和内存图片
/// 通过异步加载图片并提供构建器回调，可以根据图片的实际尺寸进行布局
///
/// 核心功能:
/// - 支持多种图片来源（网络、文件、资源、内存）
/// - 异步加载图片并获取宽高信息
/// - 通过构建器模式自定义UI展示
///
/// 使用场景:
/// - 需要根据图片实际宽高比例进行布局
/// - 图片预览和展示
/// - 自适应图片容器
// ignore: must_be_immutable
class AsperctRaioImage extends StatelessWidget {
  /// 图片URL或资源路径
  String? url;

  /// 图片文件
  File? file;

  /// 图片字节数据
  Uint8List? bytes;

  /// 图片提供者
  final ImageProvider provider;

  /// 图片类型
  late AsperctRaioImageType type;

  /// 网络/资源图片构建器
  AsyncImageWidgetBuilder<ui.Image>? builder;

  /// 文件图片构建器
  AsyncImageFileWidgetBuilder<ui.Image>? filebBuilder;

  /// 内存图片构建器
  AsyncImageMemoryWidgetBuilder<ui.Image>? memoryBuilder;

  /// 创建网络图片组件
  ///
  /// 从网络URL加载图片并获取宽高比
  ///
  /// 参数:
  /// - url: String 网络图片URL
  /// - key: Key? 组件键
  /// - builder: AsyncImageWidgetBuilder<ui.Image> 图片构建器回调
  AsperctRaioImage.network(String url, {super.key, required this.builder})
      : provider = NetworkImage(url),
        type = AsperctRaioImageType.NETWORK,
        url = url;

  /// 创建文件图片组件
  ///
  /// 从文件加载图片并获取宽高比
  ///
  /// 参数:
  /// - file: File 图片文件
  /// - key: Key? 组件键
  /// - filebBuilder: AsyncImageFileWidgetBuilder<ui.Image> 图片构建器回调
  AsperctRaioImage.file(
    File file, {
    super.key,
    required this.filebBuilder,
  })  : provider = FileImage(file),
        type = AsperctRaioImageType.FILE,
        file = file;

  /// 创建资源图片组件
  ///
  /// 从应用资源加载图片并获取宽高比
  ///
  /// 参数:
  /// - name: String 资源图片名称
  /// - key: Key? 组件键
  /// - builder: AsyncImageWidgetBuilder<ui.Image> 图片构建器回调
  AsperctRaioImage.asset(String name, {super.key, required this.builder})
      : provider = AssetImage(name, package: "individual_driver"),
        type = AsperctRaioImageType.ASSET,
        url = name;

  /// 创建内存图片组件
  ///
  /// 从内存字节数据加载图片并获取宽高比
  ///
  /// 参数:
  /// - bytes: Uint8List 图片字节数据
  /// - key: Key? 组件键
  /// - memoryBuilder: AsyncImageMemoryWidgetBuilder<ui.Image> 图片构建器回调
  AsperctRaioImage.memory(Uint8List bytes,
      {super.key, required this.memoryBuilder})
      : provider = MemoryImage(bytes),
        type = AsperctRaioImageType.MEMORY,
        bytes = bytes;

  /// 构建组件
  ///
  /// 异步加载图片并获取宽高信息，然后调用对应的构建器回调
  /// 根据图片类型选择不同的构建器处理图片
  ///
  /// 参数:
  /// - context: BuildContext 构建上下文
  ///
  /// 返回值:
  /// - Widget 构建的组件
  @override
  Widget build(BuildContext context) {
    final ImageConfiguration config = createLocalImageConfiguration(context);
    final Completer<ui.Image> completer = Completer<ui.Image>();
    final ImageStream stream = provider.resolve(config);
    late ImageStreamListener listener;
    listener = ImageStreamListener(
      (ImageInfo image, bool sync) {
        completer.complete(image.image);
        stream.removeListener(listener);
      },
      onError: (dynamic exception, StackTrace? stackTrace) {
        completer.complete();
        stream.removeListener(listener);
        FlutterError.reportError(FlutterErrorDetails(
          context: ErrorDescription('image failed to precache'),
          library: 'image resource service',
          exception: exception,
          stack: stackTrace,
          silent: true,
        ));
      },
    );
    stream.addListener(listener);

    return FutureBuilder(
        future: completer.future,
        builder: (BuildContext context, AsyncSnapshot<ui.Image> snapshot) {
          if (snapshot.hasData) {
            if (type == AsperctRaioImageType.FILE) {
              return filebBuilder!(context, snapshot, file!);
            } else if (type == AsperctRaioImageType.MEMORY) {
              return memoryBuilder!(context, snapshot, bytes!);
            } else {
              return builder!(context, snapshot, url!);
            }
          } else {
            return Container();
          }
        });
  }
}
