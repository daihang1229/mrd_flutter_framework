/// JD MRD Flutter框架库
///
/// 提供京东物流移动研发部(MRD)Flutter应用开发的核心框架和工具集。
/// 本库整合了常用的UI组件、工具类、网络请求、状态管理等功能，
/// 为京东物流移动应用提供统一的开发标准和工具链。
///
/// 核心功能:
/// - UI组件库: 提供统一风格的UI组件
/// - 网络请求: 封装网络请求和响应处理
/// - 状态管理: 提供BLoC模式的状态管理方案
/// - 工具类: 提供各类常用工具方法
/// - 扩展方法: 为基础类型提供便捷的扩展功能
///
/// 使用示例:
/// ```dart
/// import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
///
/// void main() {
///   runApp(MyApp());
/// }
/// ```
library jd.mrd_flutter_frameworks;

// 标准库导入
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:math';
import 'dart:ui' show ImageFilter;

// 第三方库导入
import 'package:bot_toast/bot_toast.dart';
import 'package:common_utils/common_utils.dart';
import 'package:dio/src/response.dart';
import 'package:flutter/cupertino.dart' as cupertino;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_network/flutter_network.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart' as gt;
import 'package:jd_flutter_lifecycle_state/flutter_lifecycle_state.dart';
import 'package:jpat_flutter_appbar/jpat_appbar_widgets.dart';
import 'package:jpat_flutter_base_pkg/jpat_flutter_base_pkg.dart';
import 'package:jpat_flutter_log_pkg/jpat_flutter_log_pkg.dart';
import 'package:jpat_triangle_pop_view/index.dart';
// 项目内部导入
import 'package:mrd_flutter_framworks/base/config.dart';
import 'package:mrd_flutter_framworks/common/native_channels.dart';
import 'package:mrd_flutter_framworks/extention/asperct_raio_image.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks/net/base_resp.dart';
import 'package:mrd_flutter_framworks/util/event_bus_event.dart';
import 'package:mrd_flutter_framworks/util/event_bus_util.dart';
import 'package:mrd_flutter_framworks/util/upgrade_utils.dart';
import 'package:mrd_flutter_framworks/verdors/engine/route/flutter_route_recorder_engine.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sp_util/sp_util.dart';
import 'package:url_launcher/url_launcher.dart';

/// 导出 jdl_design_flutter 的所有功能，让使用者无需单独添加依赖
export 'package:jdl_design_flutter/jdl_design_flutter.dart';
/// 导出 UI
export 'package:mrd_flutter_framworks/constant/theme.dart';

// base
export 'package:mrd_flutter_framworks/base/base_loading_state_getx_controller.dart';
// 基础状态管理
export 'package:mrd_flutter_framworks/base/base_page_getx.dart';
export 'package:mrd_flutter_framworks/base/safe_state.dart';
// Builder
export 'package:mrd_flutter_framworks/builder/location_extra_info.dart';
// 导出的公共API
export 'package:mrd_flutter_framworks/extention/any_extention.dart';
export 'package:mrd_flutter_framworks/extention/number_extention.dart';
export 'package:mrd_flutter_framworks/node/abs_bound_request_main_node.dart';
export 'package:mrd_flutter_framworks/node/abs_bound_request_multiple_ui_main_node.dart';
export 'package:mrd_flutter_framworks/node/abs_bound_request_ui_main_node.dart';
// 导出 node 相关
export 'package:mrd_flutter_framworks/node/abs_logic_node.dart';
export 'package:mrd_flutter_framworks/node/abs_main_node.dart';
export 'package:mrd_flutter_framworks/node/abs_multiple_ui_main_node.dart';
export 'package:mrd_flutter_framworks/node/abs_ui_main_node.dart';
export 'package:mrd_flutter_framworks/node/i_logic_node.dart';
export 'package:mrd_flutter_framworks/node/i_main_node.dart';
export 'package:mrd_flutter_framworks/node/i_node.dart';
export 'package:mrd_flutter_framworks/node/node_request.dart';
export 'package:mrd_flutter_framworks/node/node_response.dart';
export 'package:scan/scan.dart';

export 'package:mrd_flutter_framworks/net/http_dns_setting_page.dart';

// ApiNet 开放网络层封装
export 'package:mrd_flutter_framworks/net/open/api_net.dart';
export 'package:mrd_flutter_framworks/net/open/api_net_cancel_token.dart';
export 'package:mrd_flutter_framworks/net/open/api_net_types.dart';
export 'package:mrd_flutter_framworks/net/open/api_net_response.dart';

// 账户 DTO（独立导出）
export 'package:mrd_flutter_framworks/common/com_account_util.dart';

// 共用的枚举值
export 'package:mrd_flutter_framworks/constant/enum.dart';
import 'package:flutter_network/src/factory/net_global_variables.dart';

// BLoC相关组件
part 'package:mrd_flutter_framworks/bloc/bloc_provider.dart';
// 通用组件和工具
part 'package:mrd_flutter_framworks/common/base_frame_dto.dart';
part 'package:mrd_flutter_framworks/common/channels.dart';
part 'package:mrd_flutter_framworks/common/event_sink_bean.dart';
part 'package:mrd_flutter_framworks/common/extension_compat.dart';
part 'package:mrd_flutter_framworks/common/funcs.dart';
part 'package:mrd_flutter_framworks/common/text_scale_provider.dart';
// 常量定义
part 'package:mrd_flutter_framworks/constant/base_config.dart';
// 扩展方法
part 'package:mrd_flutter_framworks/extention/jpat_image.dart';
// 日志工具
part 'package:mrd_flutter_framworks/log/logger.dart';
// 网络请求相关
part 'package:mrd_flutter_framworks/net/driverapp_base_callback.dart';
part 'package:mrd_flutter_framworks/net/driverapp_builder.dart';
part 'package:mrd_flutter_framworks/net/net_work_string.dart';
// 资源定义
part 'package:mrd_flutter_framworks/res/colors.dart';
part 'package:mrd_flutter_framworks/res/dimens.dart';
// 工具类
part 'package:mrd_flutter_framworks/util/cache_utils.dart';
part 'package:mrd_flutter_framworks/util/double_utils.dart';
part 'package:mrd_flutter_framworks/util/duration_utils.dart';
part 'package:mrd_flutter_framworks/util/event_bus_utils.dart';
part 'package:mrd_flutter_framworks/util/int_utils.dart';
part 'package:mrd_flutter_framworks/util/jd_base64_utils.dart';
part 'package:mrd_flutter_framworks/util/jd_constants.dart';
part 'package:mrd_flutter_framworks/util/jd_dialog_common_utils.dart';
part 'package:mrd_flutter_framworks/util/jpat_log_utils.dart';
part 'package:mrd_flutter_framworks/util/map_utils.dart';
part 'package:mrd_flutter_framworks/util/native_utils.dart';
part 'package:mrd_flutter_framworks/util/navigator_utils.dart';
// vehicle_dispatch/ air_transport / Error: 'PermissionUtils' is imported from both 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart' and 'package:vehicle_dispatch/attestation/util/permission_utils.dart'.
// part 'package:mrd_flutter_framworks/util/permission_utils.dart';
part 'package:mrd_flutter_framworks/util/string_utils.dart';
part 'package:mrd_flutter_framworks/util/toast_utils.dart';
// 基础状态管理
part 'package:mrd_flutter_framworks/widget/base_state.dart';
part 'package:mrd_flutter_framworks/widget/base_state_with_textScale.dart';
part 'package:mrd_flutter_framworks/widget/base_stateful_widget.dart';
// UI组件
part 'package:mrd_flutter_framworks/widget/common_divider.dart';
part 'package:mrd_flutter_framworks/widget/common_widgets.dart';
part 'package:mrd_flutter_framworks/widget/fixed_size_text.dart';
part 'package:mrd_flutter_framworks/widget/jd_base_frame.dart';
part 'package:mrd_flutter_framworks/widget/jd_common_three_btn_dialog.dart';
part 'package:mrd_flutter_framworks/widget/jd_dialog_widget.dart';
part 'package:mrd_flutter_framworks/widget/jd_frame_abnormal_widget.dart';
part 'package:mrd_flutter_framworks/widget/jd_stateful_builder_base_frame.dart';
part 'package:mrd_flutter_framworks/widget/loading_translucence_widget.dart';
part 'package:mrd_flutter_framworks/widget/loading_widget.dart';
part 'package:mrd_flutter_framworks/widget/nested_scroll_view_refresh_indicator.dart';
part 'package:mrd_flutter_framworks/widget/progress_view.dart';
part 'package:mrd_flutter_framworks/widget/text_button.dart';
part 'package:mrd_flutter_framworks/widget/widget_expansion_tile.dart';

